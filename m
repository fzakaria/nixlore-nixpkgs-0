From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.333.1 -> 2.334.0
Date: Wed, 06 May 2026 15:09:40 +0000
Message-ID: <517339.c4389439014@nixpkgs.nixlore.dev>
In-Reply-To: <517339@nixpkgs.nixlore.dev>
References: <517339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517339#issuecomment-4389439014
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new test fails on sandboxed systems because it attempts to download files from the internet:
```
[xUnit.net 00:00:52.87]     GitHub.Runner.Common.Tests.Worker.ActionManagerL0.PrepareActions_DeduplicatesResolutionAcrossDepthLevels [FAIL]
[xUnit.net 00:00:52.87]       GitHub.DistributedTask.WebApi.FailedToDownloadActionException : Failed to download archive 'https://api.github.com/repos/TingluoHuang/runner_L0/tarball/CompositePrestep' after 3 attempts.
[xUnit.net 00:00:52.87]       ---- System.Net.Http.HttpRequestException : Resource temporarily unavailable (api.github.com:443)
[xUnit.net 00:00:52.87]       -------- System.Net.Sockets.SocketException : Resource temporarily unavailable
[xUnit.net 00:00:52.87]       Stack Trace:
[xUnit.net 00:00:52.87]         /_/src/Runner.Worker/ActionManager.cs(1496,0): at GitHub.Runner.Worker.ActionManager.DownloadRepositoryArchive(IExecutionContext executionContext, String downloadUrl, String downloadAuthToken, String archiveFile)
[xUnit.net 00:00:52.87]         /_/src/Runner.Worker/ActionManager.cs(1114,0): at GitHub.Runner.Worker.ActionManager.DownloadRepositoryActionAsync(IExecutionContext executionContext, ActionDownloadInfo downloadInfo)
[xUnit.net 00:00:52.87]         /_/src/Runner.Worker/ActionManager.cs(231,0): at GitHub.Runner.Worker.ActionManager.PrepareActionsRecursiveAsync(IExecutionContext executionContext, PrepareActionsState state, IEnumerable`1 actions, Dictionary`2 resolvedDownloadInfos, Int
32 depth, Guid parentStepId)
[xUnit.net 00:00:52.87]         /_/src/Runner.Worker/ActionManager.cs(115,0): at GitHub.Runner.Worker.ActionManager.PrepareActionsAsync(IExecutionContext executionContext, IEnumerable`1 steps, Guid rootStepId)
[xUnit.net 00:00:52.87]         /_/src/Test/L0/Worker/ActionManagerL0.cs(1430,0): at GitHub.Runner.Common.Tests.Worker.ActionManagerL0.PrepareActions_DeduplicatesResolutionAcrossDepthLevels()
[xUnit.net 00:00:52.87]            at System.Threading.Tasks.Task.<>c.<ThrowAsync>b__128_0(Object state)
[xUnit.net 00:00:52.87]         ----- Inner Stack Trace -----
[xUnit.net 00:00:52.87]            at System.Net.Http.HttpConnectionPool.ConnectToTcpHostAsync(String host, Int32 port, HttpRequestMessage initialRequest, Boolean async, CancellationToken cancellationToken)
[xUnit.net 00:00:52.87]            at System.Net.Http.HttpConnectionPool.ConnectAsync(HttpRequestMessage request, Boolean async, CancellationToken cancellationToken)
[xUnit.net 00:00:52.87]            at System.Net.Http.HttpConnectionPool.CreateHttp11ConnectionAsync(HttpRequestMessage request, Boolean async, CancellationToken cancellationToken)
[xUnit.net 00:00:52.87]            at System.Net.Http.HttpConnectionPool.AddHttp11ConnectionAsync(QueueItem queueItem)
[xUnit.net 00:00:52.87]            at System.Threading.Tasks.TaskCompletionSourceWithCancellation`1.WaitWithCancellationAsync(CancellationToken cancellationToken)
[xUnit.net 00:00:52.87]            at System.Net.Http.HttpConnectionPool.SendWithVersionDetectionAndRetryAsync(HttpRequestMessage request, Boolean async, Boolean doRequestAuth, CancellationToken cancellationToken)
[xUnit.net 00:00:52.87]            at System.Net.Http.RedirectHandler.SendAsync(HttpRequestMessage request, Boolean async, CancellationToken cancellationToken)
[xUnit.net 00:00:52.87]            at System.Net.Http.HttpClient.<SendAsync>g__Core|83_0(HttpRequestMessage request, HttpCompletionOption completionOption, CancellationTokenSource cts, Boolean disposeCts, CancellationTokenSource pendingRequestsCts, CancellationToken ori
ginalCancellationToken)
[xUnit.net 00:00:52.87]         /_/src/Runner.Worker/ActionManager.cs(1420,0): at GitHub.Runner.Worker.ActionManager.DownloadRepositoryArchive(IExecutionContext executionContext, String downloadUrl, String downloadAuthToken, String archiveFile)
[xUnit.net 00:00:52.87]         ----- Inner Stack Trace -----
[xUnit.net 00:00:52.87]            at System.Net.Sockets.Socket.AwaitableSocketAsyncEventArgs.ThrowException(SocketError error, CancellationToken cancellationToken)
[xUnit.net 00:00:52.87]            at System.Net.Sockets.Socket.AwaitableSocketAsyncEventArgs.System.Threading.Tasks.Sources.IValueTaskSource.GetResult(Int16 token)
[xUnit.net 00:00:52.87]            at System.Net.Sockets.Socket.<ConnectAsync>g__WaitForConnectWithCancellation|285_0(AwaitableSocketAsyncEventArgs saea, ValueTask connectTask, CancellationToken cancellationToken)
[xUnit.net 00:00:52.87]            at System.Net.Http.HttpConnectionPool.ConnectToTcpHostAsync(String host, Int32 port, HttpRequestMessage initialRequest, Boolean async, CancellationToken cancellationToken)
  Failed GitHub.Runner.Common.Tests.Worker.ActionManagerL0.PrepareActions_DeduplicatesResolutionAcrossDepthLevels [43 s]
  Error Message:
   GitHub.DistributedTask.WebApi.FailedToDownloadActionException : Failed to download archive 'https://api.github.com/repos/TingluoHuang/runner_L0/tarball/CompositePrestep' after 3 attempts.
---- System.Net.Http.HttpRequestException : Resource temporarily unavailable (api.github.com:443)
-------- System.Net.Sockets.SocketException : Resource temporarily unavailable
```
Let's see whether this one can be fixed or needs to be disabled.
Contributions welcome.
