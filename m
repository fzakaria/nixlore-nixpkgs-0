From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.18.2 -> 0.19.4
Date: Wed, 22 Oct 2025 01:06:09 +0000
Message-ID: <454144.c3430080006@nixpkgs.nixlore.dev>
In-Reply-To: <454144@nixpkgs.nixlore.dev>
References: <454144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454144#issuecomment-3430080006
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64 failure is [`JobStateTransitionTests.Should_Transition_From_Running_To_Cancelled()`](https://github.com/Nexus-Mods/NexusMods.App/blob/v0.19.4/tests/NexusMods.Jobs.Tests/Unit/JobStateTransitionTests.cs#L84-L107):
```
[xUnit.net 00:00:00.49]     NexusMods.Jobs.Tests.Unit.JobStateTransitionTests.Should_Transition_From_Running_To_Cancelled [FAIL]
[xUnit.net 00:00:00.49]       Assert.ThrowsAny() Failure: No exception was thrown
[xUnit.net 00:00:00.49]       Expected: typeof(System.OperationCanceledException)
[xUnit.net 00:00:00.49]       Stack Trace:
[xUnit.net 00:00:00.49]         /build/source/tests/NexusMods.Jobs.Tests/Unit/JobStateTransitionTests.cs(103,0): at NexusMods.Jobs.Tests.Unit.JobStateTransitionTests.Should_Transition_From_Running_To_Cancelled()
  Passed NexusMods.Jobs.Tests.Unit.JobCancellationTests.Should_Not_Cancel_Completed_Jobs [13 ms]
  Passed NexusMods.Jobs.Tests.Examples.BestPractices.CancellationExample.DemonstrateSuccessfulCompletion [6 ms]
  Passed NexusMods.Jobs.Tests.Unit.JobMonitorTrackingTests.Should_Filter_ChangeSet_By_Job_Type [73 ms]
  Passed NexusMods.Jobs.Tests.Unit.JobPauseResumeTests.Should_Cancel_Paused_Job [16 ms]
  Failed NexusMods.Jobs.Tests.Unit.JobStateTransitionTests.Should_Transition_From_Running_To_Cancelled [26 ms]
  Error Message:
   Assert.ThrowsAny() Failure: No exception was thrown
Expected: typeof(System.OperationCanceledException)
  Stack Trace:
     at NexusMods.Jobs.Tests.Unit.JobStateTransitionTests.Should_Transition_From_Running_To_Cancelled() in /build/source/tests/NexusMods.Jobs.Tests/Unit/JobStateTransitionTests.cs:line 103
  Passed NexusMods.Jobs.Tests.Unit.JobCancellationTests.Should_Cancel_All_Active_Jobs [21 ms]
  Passed NexusMods.Jobs.Tests.Unit.JobPauseResumeTests.Should_Cancel_Instead_Of_Pause_When_SupportsPausing_Is_False [18 ms]
  Passed NexusMods.Jobs.Tests.Unit.JobStateTransitionTests.Should_Transition_From_Running_To_Failed_On_Exception [19 ms]
  Passed NexusMods.Jobs.Tests.Unit.JobStateTransitionTests.Should_Start_And_Complete_Successfully [1 ms]
  Passed NexusMods.Jobs.Tests.Unit.JobCancellationTests.Should_Cancel_Job_By_Task_Reference [22 ms]
  Passed NexusMods.Jobs.Tests.Unit.JobProgressReportingTests.Should_Handle_Indeterminate_Progress [172 ms]
  Passed NexusMods.Jobs.Tests.Unit.JobProgressReportingTests.Should_Report_Rate_Of_Progress [153 ms]
  Passed NexusMods.Jobs.Tests.Unit.JobProgressReportingTests.Should_Report_Progress_As_Percentage [56 ms]
  Passed NexusMods.Jobs.Tests.Examples.BestPractices.PauseResumeExample.DemonstratePauseAndResume [407 ms]
```

Given it passed on the unfree build and is unrelated to unrar or 7zip, I'm going to say it's an intermittent failure. Reading the [implementation](https://github.com/Nexus-Mods/NexusMods.App/blob/v0.19.4/tests/NexusMods.Jobs.Tests/Unit/JobStateTransitionTests.cs#L84-L107), I'm wondering if the test is timing based (cc upstream: @Sewer56)
