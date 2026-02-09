From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dotnet-sdk`: Source-built SDK missing Windows-specific assembly stubs (e.g. IISServerOptions), which are present in official binaries
Date: Mon, 09 Feb 2026 07:02:24 +0000
Message-ID: <488625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488625
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The source-built .NET SDK (`pkgs.dotnetCorePackages.sdk_9_0` and others) seem to be partially or fully missing stubs for Windows-specific assemblies like `Microsoft.AspNetCore.Server.IIS` which are present in the official binaries.

This has led me to encountering a `TypeLoadException` when these types are referenced. 

***Note:*** This does not happen when using `sdk_9_0-bin` (official binaries).

**Error encountered:**

```
System.TypeLoadException: Could not load type 'Microsoft.AspNetCore.Builder.IISServerOptions' 
from assembly 'Microsoft.AspNetCore.Server.IIS, Version=9.0.0.0, Culture=neutral'
```

### Steps to reproduce

1. Install source-built SDK on NixOS:
```nix
environment.systemPackages = [ pkgs.dotnetCorePackages.sdk_9_0 ];
```

2. Clone BaGetter

```
git clone https://github.com/bagetter/BaGetter
cd BaGetter
```

For reference, I used commit `08bb7436832fa98c3628fc222ec3210522052aad`

3. Build and run tests:

```
dotnet test
```

4. Observe `TypeLoadException` during test execution when the CLR attempts to load `Microsoft.AspNetCore.Builder.IISServerOptions` from `Microsoft.AspNetCore.Server.IIS`.

### Expected behaviour

Self-built SDK should have parity with the binaries released by Microsoft, otherwise projects which work on other distros may not work here.

### Additional context

- Upstream reference: https://github.com/bagetter/BaGetter/issues/264#issuecomment-3869670151
- Affected packages: `dotnetCorePackages.sdk_9_0`, possibly others.
- Not affected: Binary SDKs (`*-bin` packages)


### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.31.3`
- nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`

### Notify maintainers

@corngood 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/488625
