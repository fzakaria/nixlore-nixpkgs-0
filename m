From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: assetripper: opening files not possible
Date: Mon, 26 Jan 2026 21:53:41 +0000
Message-ID: <484171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484171
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

It's not actually possible to open any file or folder when using Asset Ripper:

### Steps to reproduce

Start Asset Ripper and try to open any file

### Expected behaviour

A file browser opens

### Screenshots

_No response_

### Relevant log output
```console
System.TypeInitializationException: The type initializer for 'AssetRipper.NativeDialogs.NativeDialog' threw an exception.
 ---> System.AggregateException: One or more errors occurred. (An error occurred trying to start process '/bin/bash' with working directory '/home/marco/nixos'. No such file or directory)
 ---> System.ComponentModel.Win32Exception (2): An error occurred trying to start process '/bin/bash' with working directory '/home/marco/nixos'. No such file or directory
   at System.Diagnostics.Process.ForkAndExecProcess(ProcessStartInfo startInfo, String resolvedFilename, String[] argv, String[] envp, String cwd, Boolean setCredentials, UInt32 userId, UInt32 groupId, UInt32[] groups, Int32& stdinFd, Int32& stdoutFd, Int32& stderrFd, Boolean usesTerminal, Boolean throwOnNoExec)
   at System.Diagnostics.Process.StartCore(ProcessStartInfo startInfo)
   at AssetRipper.NativeDialogs.ProcessExecutor.<TryRun>g__TryRunProcess|1_0(Process process)
   at AssetRipper.NativeDialogs.ProcessExecutor.HasCommand(String command)
   at AssetRipper.NativeDialogs.LinuxHelper.HasZenity()
   at AssetRipper.NativeDialogs.LinuxHelper.HasSupportedBackend()
   --- End of inner exception stack trace ---
   at System.Threading.Tasks.Task.Wait(Int32 millisecondsTimeout, CancellationToken cancellationToken)
   at System.Threading.Tasks.Task.Wait()
   at AssetRipper.NativeDialogs.NativeDialog.WaitForResult[T](Task`1 task)
   at AssetRipper.NativeDialogs.NativeDialog..cctor()
   --- End of inner exception stack trace ---
   at AssetRipper.NativeDialogs.NativeDialog.get_SupportedLinux()
   at AssetRipper.NativeDialogs.NativeDialog.get_Supported()
   at AssetRipper.GUI.Web.Pages.Commands.LoadFolder.AssetRipper.GUI.Web.Pages.ICommand.Execute(HttpRequest request) in /build/source/Source/AssetRipper.GUI.Web/Pages/Commands.cs:line 73
   at AssetRipper.GUI.Web.Pages.Commands.HandleCommand[T](HttpContext context) in /build/source/Source/AssetRipper.GUI.Web/Pages/Commands.cs:line 165
   at Swashbuckle.AspNetCore.SwaggerUI.SwaggerUIMiddleware.Invoke(HttpContext httpContext)
   at AssetRipper.GUI.Web.ErrorHandlingMiddleware.InvokeAsync(HttpContext context, RequestDelegate next) in /build/source/Source/AssetRipper.GUI.Web/ErrorHandlingMiddleware.cs:line 12
```
### Additional context
```
nix run 'nixpkgs#assetripper' -- --version
AssetRipper.GUI.Web 1.3.9
Copyright © ds5678
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 25.11 (Xantusia), 25.11.20260122.078d69f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/ws6jqxhhvy2nzjqmp7h8a1546ygrsfk6-source`

### Notify maintainers

@YoshiRulz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484171
