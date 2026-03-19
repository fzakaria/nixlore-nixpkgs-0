From: "tolkonepiu" <tolkonepiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghostty-bin: fails to launch on aarch64-darwin with code signature invalid since 1.3.0
Date: Thu, 19 Mar 2026 02:36:21 +0000
Message-ID: <501200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501200
X-GitHub-Login: tolkonepiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`ghostty-bin` stopped launching correctly on macOS starting with version 1.3.0. The same issue is still present in 1.3.1.

On launch, macOS immediately terminates the app with a code signing error:

`EXC_CRASH (SIGKILL (Code Signature Invalid))`
`Termination Reason: Namespace CODESIGNING, Code 4, Launch Constraint Violation`

This appears to affect the packaged `.app` bundle used by `ghostty-bin` on Apple Silicon macOS.

### Steps to reproduce

1. Install or update `ghostty-bin` to version 1.3.0 or 1.3.1 from Nixpkgs on macOS.
2. Launch Ghostty from the application bundle or via the generated app entry.
3. Observe that the application does not start.
4. macOS immediately kills the process with a code signing / launch constraint violation.

### Expected behaviour

Ghostty should launch normally on macOS, as it did before version 1.3.0.

### Screenshots

https://github.com/user-attachments/assets/3f2db574-5d12-490b-8059-ca2563d1cf5c

### Relevant log output
```console
Process:             ghostty [5171]
Path:                /Users/USER/*/Ghostty.app/Contents/MacOS/ghostty
Identifier:          com.mitchellh.ghostty
Version:             1.3.1 (15212)
Code Type:           ARM-64 (Native)
Hardware Model:      Mac16,8
OS Version:          macOS 26.3.1 (25D2128)

Exception Type:    EXC_CRASH (SIGKILL (Code Signature Invalid))
Exception Codes:   0x0000000000000000, 0x0000000000000000

Termination Reason:  Namespace CODESIGNING, Code 4, Launch Constraint Violation

Binary Images:
       0x1063ac000 -        0x10644bfff dyld_path_missing (*) <044cd67e-3a0a-3ca4-8bb3-a9687d5328fe> /dyld_path_missing
       0x104dd4000 -        0x105b7ffff main_executable_path_missing (*) <c87d5573-6aeb-3a18-a0c7-240645cd8b37> /main_executable_path_missing

Error Formulating Crash Report:
dyld_process_snapshot_get_shared_cache failed
```
### Additional context

A previous `ghostty-bin` version worked correctly on the same machine before upgrading.
Reinstalling the package did not resolve the issue.

### System metadata
``` 
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.17.0) 2.33.3`
 - nixpkgs: `/nix/store/s0bdxxy4gki016irflyqlxy5mzr96kin-source`
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Enzime

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501200
