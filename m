From: "lpn256" <lpn256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n-m3u8dl-re: shaka-packager not found, init log failed in read-only nix store fs
Date: Thu, 29 Oct 2026 18:06:31 +0000
Message-ID: <580617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580617
X-GitHub-Login: lpn256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Attempting to use the program in a nix-shell (including with shaka-packager) results in erroring.

### Steps to reproduce

1. Have a Widevine .wvd file
2. Import it into [Vineless](https://github.com/Ingan121/Vineless).
3. Visit a site with Widevine protection, get the command from the extension
4. Create a `nix-shell -p n-m3u8dl-re shaka-packager`
5. Recieve error.

### Minimal reproducer
```nix

```
### Expected behaviour

Downloading of a DASH stream.

### Screenshots

https://github.com/user-attachments/assets/bda0ca2a-2ca7-498d-b64f-a10a8b752e5f

### Relevant log output
```console
10:56:23.953 ERROR: Init log failed! Read-only file system : '/nix/store/3v5dyqag4crr675b2zap8i45mxk6b5fh-n-m3u8dl-re-0.5.1-beta/lib/n-m3u8dl-re/Logs'
10:56:23.994 INFO : N_m3u8DL-RE (Beta version) 20251029
Unhandled exception: System.IO.FileNotFoundException: shaka-packager not found, please download at: https://github.com/shaka-project/shaka-packager/releases
   at N_m3u8DL_RE.Program.DoWorkAsync(MyOption option) in /build/source/src/N_m3u8DL-RE/Program.cs:line 175
   at System.CommandLine.Command.<>c__DisplayClass33_0.<<SetAction>b__0>d.MoveNext()
--- End of stack trace from previous location ---
   at System.CommandLine.Invocation.InvocationPipeline.InvokeAsync(ParseResult parseResult, CancellationToken cancellationToken)
```
### Additional context

_No response_

### System metadata

[mothwoman-msi@nixos:~/Desktop/archive]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.05 (Yarara), 26.05.20261028.08d3a97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/dz0gmppia7qcndbv578jcrvzlajbxmny-source`

### Notify maintainers

@phanirithvij
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580617
