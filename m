From: "Millrocious" <Millrocious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/buildDotnetGlobalTool: dotnet lambda test tool via buildDotnetGlobalTool doesn't work
Date: Fri, 25 Jul 2025 14:48:47 +0000
Message-ID: <428365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428365
X-GitHub-Login: Millrocious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

dotnet-lambda-test-tool-8.0 built with buildDotnetGlobalTool fails at runtime. One error occurs due to missing Lambda entry assembly, and another due to denied access to /root path, likely due to sandbox or permission issues in a Nix/NixOS context.

### Steps to reproduce

1. Use buildDotnetGlobalTool to package Amazon.Lambda.TestTool-8.0.
2. Run dotnet-lambda-test-tool-8.0 --port 5550 in a typical Lambda project directory.
3. Observe runtime crash with different errors in different terminals:
  1. Missing entry assembly.
  2. Denied access to Wine path /root.

### Expected behaviour

The tool should start a local Lambda test server and detect the project’s compiled entry point without crashing or trying to access /root.

### Screenshots

_No response_

### Relevant log output

```console
This is from zed terminal

dotnet-lambda-test-tool-8.0 --port 5550
AWS .NET 8.0 Mock Lambda Test Tool (0.16.3) Unknown error occurred causing process exit: Failed to find Lambda project entry assembly in the specified directory (/home/nixhost/millrocious-nixos) at Amazon.Lambda.TestTool.Runtime.LocalLambdaRuntime.Initialize(String directory, IAWSService awsService) in C:\build\Tools\LambdaTestTool\src\Amazon.Lambda.TestTool\Runtime\LocalLambdaRuntime.cs:line 60 at Amazon.Lambda.TestTool.Runtime.LocalLambdaRuntime.Initialize(String directory) in C:\build\Tools\LambdaTestTool\src\Amazon.Lambda.TestTool\Runtime\LocalLambdaRuntime.cs:line 46 at Amazon.Lambda.TestTool.TestToolStartup.Startup(String productName, Action`2 uiStartup, String[] args, RunConfiguration runConfiguration) in C:\build\Tools\LambdaTestTool\src\Amazon.Lambda.TestTool\TestToolStartup.cs:line 74

This is from ghostty terminal

dotnet-lambda-test-tool-8.0 --port 5550
AWS .NET 8.0 Mock Lambda Test Tool (0.16.3)
Unknown error occurred causing process exit: Access to the path '/home/nixhost/.wine/dosdevices/z:/root' is denied.

at System.IO.Enumeration.FileSystemEnumerator`1.CreateDirectoryHandle(String path, Boolean ignoreNotFound)
at System.IO.Enumeration.FileSystemEnumerator`1.DequeueNextDirectory()
at System.IO.Enumeration.FileSystemEnumerator`1.DirectoryFinished()
at System.IO.Enumeration.FileSystemEnumerator`1.FindNextEntry(Byte* entryBufferPtr, Int32 bufferLength)
at System.IO.Enumeration.FileSystemEnumerator`1.MoveNext()
at System.Collections.Generic.List`1..ctor(IEnumerable`1 collection)
at System.IO.DirectoryInfo.GetFiles(String searchPattern, EnumerationOptions enumerationOptions)
at Amazon.Lambda.TestTool.Utils.SearchLatestCompilationDirectory(String debugDirectory) in C:\build\Tools\LambdaTestTool\src\Amazon.Lambda.TestTool\Utils.cs:line 245

at Amazon.Lambda.TestTool.TestToolStartup.Startup(String productName, Action`2 uiStartup, String[] args, RunConfiguration runConfiguration) in C:\build\Tools\LambdaTestTool\src\Amazon.Lambda.TestTool\TestToolStartup.cs:line 72
```

### Additional context

The tool tries to access Windows-like paths via Wine despite being run on native Linux.
This may indicate incorrect runtime targeting or embedded Windows-specific logic.
Tool was built using .NET 8 SDK/runtime via buildDotnetGlobalTool.

### System metadata

- system: "x86_64-linux"
 - host os: Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11pre832220.c87b95e25065
 - multi-user?: yes
 - sandbox: yes
 - version: nix-env (Nix) 2.28.4
 - channels(root): "nixos"
 - nixpkgs: /nix/store/fdj8dzj61v63p3861kk3gsgcfdsiaghl-nixos/nixos

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428365
