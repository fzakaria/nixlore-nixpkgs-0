From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Grayjay: does not launch under COSMIC DE
Date: Thu, 12 Feb 2026 01:34:43 +0000
Message-ID: <489611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489611
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Grayjay will open a window after about 20 seconds, but the window will be blank. Forcing X11 immediately causes a crash.

### Steps to reproduce

Launch `Grayjay`.

### Expected behaviour

Grayjay works

### Screenshots

https://github.com/user-attachments/assets/f8ba601f-7290-47de-a26c-b0c8c34c5f34

### Relevant log output
```console
❯ Grayjay 
Failed to initialize log file: Read-only file system : '/nix/store/khfj38dr5247m5b9xdqdh8sj1lllyn37-grayjay-13/lib/grayjay/log.txt'
[2026-02-11 17:31:39.803] [INFO] [ManagedThreadPool] New threadpool created (16)
[2026-02-11 17:31:39.855] [INFO] [ManagedThreadPool] New threadpool created (4)
[2026-02-11 17:31:39.855] [INFO] [Program] AppContext.BaseDirectory: /nix/store/khfj38dr5247m5b9xdqdh8sj1lllyn37-grayjay-13/lib/grayjay/
[2026-02-11 17:31:39.860] [INFO] [Program] Base Directory: /home/gavin/.local/share/Grayjay
[2026-02-11 17:31:39.860] [INFO] [Program] Temporary Directory: /home/gavin/.local/share/Grayjay/temp_files
[2026-02-11 17:31:39.866] [INFO] [Program] Log Level: Warning
[2026-02-11 17:31:39.866] [INFO] [Program] Log file path: /home/gavin/.local/share/Grayjay/log.txt
Log flusher exited with exception: System.Threading.Tasks.TaskCanceledException: A task was canceled.
   at Grayjay.Desktop.POC.Log.<.ctor>b__7_0()
[2026-02-11 17:32:05.381] [WARNING] [StatePlatform] StatePlatform Initialize
[2026-02-11 17:32:05.562] [WARNING] [StateDownloads] Found 0 redundant downloaded files, deleting
^C[2026-02-11 17:32:22.565] [ERROR] [T] An exception occurred in the IPC
Exception: The operation was canceled.
Stack Trace:    at System.Threading.CancellationToken.ThrowOperationCanceledException()
   at System.Threading.CancellationToken.ThrowIfCancellationRequested()
   at System.Net.Sockets.Socket.AwaitableSocketAsyncEventArgs.ThrowException(SocketError error, CancellationToken cancellationToken)
   at System.Net.Sockets.Socket.AwaitableSocketAsyncEventArgs.System.Threading.Tasks.Sources.IValueTaskSource<System.Int32>.GetResult(Int16 token)
   at System.IO.Pipes.PipeStream.ReadAsyncCore(Memory`1 destination, CancellationToken cancellationToken)
   at System.IO.Stream.ReadAtLeastAsyncCore(Memory`1 buffer, Int32 minimumBytes, Boolean throwOnEndOfStream, CancellationToken cancellationToken)
   at System.Runtime.CompilerServices.PoolingAsyncValueTaskMethodBuilder`1.StateMachineBox`1.System.Threading.Tasks.Sources.IValueTaskSource.GetResult(Int16 token)
   at DotCef.DotCefProcess.<Start>b__28_3()
Log flusher exited with exception: System.Threading.Tasks.TaskCanceledException: A task was canceled.
   at Grayjay.Desktop.POC.Log.<.ctor>b__7_0()

❯ env \
  DISPLAY=:1 \
  XDG_SESSION_TYPE=x11 \
  WAYLAND_DISPLAY= \
  GDK_BACKEND=x11 \
  QT_QPA_PLATFORM=xcb \
  Grayjay
Failed to initialize log file: Read-only file system : '/nix/store/khfj38dr5247m5b9xdqdh8sj1lllyn37-grayjay-13/lib/grayjay/log.txt'
[2026-02-11 17:32:25.626] [INFO] [ManagedThreadPool] New threadpool created (16)
[2026-02-11 17:32:25.669] [INFO] [ManagedThreadPool] New threadpool created (4)
[2026-02-11 17:32:25.670] [INFO] [Program] AppContext.BaseDirectory: /nix/store/khfj38dr5247m5b9xdqdh8sj1lllyn37-grayjay-13/lib/grayjay/
[2026-02-11 17:32:25.674] [INFO] [Program] Base Directory: /home/gavin/.local/share/Grayjay
[2026-02-11 17:32:25.675] [INFO] [Program] Temporary Directory: /home/gavin/.local/share/Grayjay/temp_files
[2026-02-11 17:32:25.681] [INFO] [Program] Log Level: Warning
[2026-02-11 17:32:25.681] [INFO] [Program] Log file path: /home/gavin/.local/share/Grayjay/log.txt
Log flusher exited with exception: System.Threading.Tasks.TaskCanceledException: A task was canceled.
   at Grayjay.Desktop.POC.Log.<.ctor>b__7_0()
[2026-02-11 17:32:25.850] [ERROR] [T] An exception occurred in the IPC
Exception: Unable to read beyond the end of the stream.
Stack Trace:    at System.IO.Stream.ReadAtLeastAsyncCore(Memory`1 buffer, Int32 minimumBytes, Boolean throwOnEndOfStream, CancellationToken cancellationToken)
   at System.Runtime.CompilerServices.PoolingAsyncValueTaskMethodBuilder`1.StateMachineBox`1.System.Threading.Tasks.Sources.IValueTaskSource.GetResult(Int16 token)
   at DotCef.DotCefProcess.<Start>b__28_3()
[2026-02-11 17:32:25.865] [ERROR] [Program] Unhandled exception occurred: System.Threading.Tasks.TaskCanceledException: A task was canceled.
   at DotCef.DotCefProcess.CallAsync(OpcodeController opcode, Byte[] body, Int32 offset, Int32 size, CancellationToken cancellationToken)
   at DotCef.DotCefProcess.CreateWindowAsync(String url, Int32 minimumWidth, Int32 minimumHeight, Int32 preferredWidth, Int32 preferredHeight, Boolean fullscreen, Boolean contextMenuEnable, Boolean shown, Boolean developerToolsEnabled, Boolean resizable, Boolean frameless, Boolean centered, Boolean proxyRequests, Boolean logConsole, Func`3 requestProxy, Boolean modifyRequests, Func`3 requestModifier, Boolean modifyRequestBody, String title, String iconPath, String appId, CancellationToken cancellationToken)
   at Grayjay.Desktop.Program.EntryPoint(String[] args)
   at Grayjay.Desktop.Program.Main(String[] args)

❯ Grayjay 
Failed to initialize log file: Read-only file system : '/nix/store/khfj38dr5247m5b9xdqdh8sj1lllyn37-grayjay-13/lib/grayjay/log.txt'
[2026-02-11 17:32:58.998] [INFO] [ManagedThreadPool] New threadpool created (16)
[2026-02-11 17:32:59.044] [INFO] [ManagedThreadPool] New threadpool created (4)
[2026-02-11 17:32:59.044] [INFO] [Program] AppContext.BaseDirectory: /nix/store/khfj38dr5247m5b9xdqdh8sj1lllyn37-grayjay-13/lib/grayjay/
[2026-02-11 17:32:59.048] [INFO] [Program] Base Directory: /home/gavin/.local/share/Grayjay
[2026-02-11 17:32:59.049] [INFO] [Program] Temporary Directory: /home/gavin/.local/share/Grayjay/temp_files
[2026-02-11 17:32:59.054] [INFO] [Program] Log Level: Warning
[2026-02-11 17:32:59.054] [INFO] [Program] Log file path: /home/gavin/.local/share/Grayjay/log.txt
Log flusher exited with exception: System.Threading.Tasks.TaskCanceledException: A task was canceled.
   at Grayjay.Desktop.POC.Log.<.ctor>b__7_0()
[2026-02-11 17:33:24.625] [WARNING] [StatePlatform] StatePlatform Initialize
[2026-02-11 17:33:24.836] [WARNING] [StateDownloads] Found 0 redundant downloaded files, deleting
[2026-02-11 17:33:25.306] [WARNING] [StateTelemetry] Failed to submit launch telemtry
^C[2026-02-11 17:33:45.257] [ERROR] [T] An exception occurred in the IPC
Exception: The operation was canceled.
Stack Trace:    at System.Threading.CancellationToken.ThrowOperationCanceledException()
   at System.Threading.CancellationToken.ThrowIfCancellationRequested()
   at System.Net.Sockets.Socket.AwaitableSocketAsyncEventArgs.ThrowException(SocketError error, CancellationToken cancellationToken)
   at System.Net.Sockets.Socket.AwaitableSocketAsyncEventArgs.System.Threading.Tasks.Sources.IValueTaskSource<System.Int32>.GetResult(Int16 token)
   at System.IO.Pipes.PipeStream.ReadAsyncCore(Memory`1 destination, CancellationToken cancellationToken)
   at System.IO.Stream.ReadAtLeastAsyncCore(Memory`1 buffer, Int32 minimumBytes, Boolean throwOnEndOfStream, CancellationToken cancellationToken)
   at System.Runtime.CompilerServices.PoolingAsyncValueTaskMethodBuilder`1.StateMachineBox`1.System.Threading.Tasks.Sources.IValueTaskSource.GetResult(Int16 token)
   at DotCef.DotCefProcess.<Start>b__28_3()
Log flusher exited with exception: System.Threading.Tasks.TaskCanceledException: A task was canceled.
   at Grayjay.Desktop.POC.Log.<.ctor>b__7_0()
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.112-rt63, NixOwOS, 26.05 (Yarara), 26.05.20260202.cb369ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1+1`
 - nixpkgs: `/nix/store/8rqf4w66r61rp58ffqnpjni2zlg4cyhs-source`

### Notify maintainers

@samfundev

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489611
