From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lmstudio
Date: Wed, 25 Mar 2026 10:20:14 +0000
Message-ID: <503315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503315
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Run `NIXPKGS_ALLOW_UNFREE=1 nix-build -A pkgs.lmstudio`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: installPhase
The following argument was not expected: --deep
Run with --help for more information.
Ejecting temp directory
"disk4" ejected.
error: Cannot build '/nix/store/3dczz31xkyy8f4rc27ns6v1rq1gsbwc4-lmstudio-0.4.7-4.drv'.
```

### Additional context

https://github.com/NixOS/nixpkgs/blob/fdc7b8f7b30fdbedec91b71ed82f36e1637483ed/pkgs/by-name/lm/lmstudio/darwin.nix#L41-L42

If I try to remove the `--deep` from there:

```
Running phase: installPhase
libc++abi: terminating due to uncaught exception of type SigTool::NotAMachOFileException: std::exception
/nix/store/4c9ajc7qmxd8kaanj1c9v0fbi60bn805-stdenv-darwin/setup: line 1787: 44597 Abort trap: 6              codesign --force --sign - "$out/Applications/LM Studio.app"
Ejecting temp directory
"disk4" ejected.
error: Cannot build '/nix/store/z1ykfhl8b18fp9nq55wa9419f1ghs595-lmstudio-0.4.7-4.drv'.
```

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/hc69xdb34jkb3pmlx87q5xmrmxl40kkb-nixpkgs/nixpkgs`



### Notify maintainers

@crertel 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503315
