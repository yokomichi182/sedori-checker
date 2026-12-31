$t = Get-ScheduledTask -TaskName 'SedoriRadarDaily' -ErrorAction SilentlyContinue
if ($t) {
  $t | Format-List TaskName,State,TaskPath
  Get-ScheduledTaskInfo -TaskName 'SedoriRadarDaily' | Format-List LastRunTime,LastTaskResult,NextRunTime,NumberOfMissedRuns
} else {
  Write-Host 'NOT FOUND: SedoriRadarDaily is not registered'
}
Write-Host '--- All tasks matching Sedori ---'
Get-ScheduledTask | Where-Object { $_.TaskName -like '*Sedori*' } | Format-List TaskName,State,TaskPath
