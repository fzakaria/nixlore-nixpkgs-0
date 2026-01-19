From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `dotnetCorePackages.sdk_9_0-source` since Y2026 #479348
Date: Mon, 19 Jan 2026 11:22:35 +0000
Message-ID: <481603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481603
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

.NET SDK `{8,9,10}` fails to build since 2026-01-01 due to upstream bug: https://github.com/dotnet/dotnet/issues/4037. Upstream fixes them by publishing new version: https://github.com/dotnet/dotnet/pull/4043, and nixpkgs get updated in #479908 then backported to `25.11` in #480189.
But [`dotnetCorePackages.sdk_9_0-source`](https://github.com/NixOS/nixpkgs/blob/72ac591e737060deab2b86d6952babd1f896d7c5/pkgs/development/compilers/dotnet/default.nix#L182) is [bootstrapping](https://github.com/NixOS/nixpkgs/blob/49213403e38ca893cafc83571d05bebbb782ff89/pkgs/development/compilers/dotnet/9/default.nix#L8) build that requires building previous version [`9.0.111`](https://github.com/NixOS/nixpkgs/blob/72ac591e737060deab2b86d6952babd1f896d7c5/pkgs/development/compilers/dotnet/9/bootstrap-sdk.nix#L485) of SDK that affected by Y2026 to build the updated version `9.0.113`.
This also will cause [`jetbrains.{rider,clion}`](https://github.com/NixOS/nixpkgs/blob/72ac591e737060deab2b86d6952babd1f896d7c5/pkgs/applications/editors/jetbrains/default.nix#L49) that depends on `sdk_9_0-source` fails to build.

IMO there's two ways to fix this:
1. patch the bootstrap SDK `9.0.111` with #479689.
2. update the bootstrap SDK to `9.0.113` and its dependencies([`commonPackages hostPackages targetPackages`](https://github.com/NixOS/nixpkgs/blob/72ac591e737060deab2b86d6952babd1f896d7c5/pkgs/development/compilers/dotnet/9/bootstrap-sdk.nix#L520)) to runtime `9.0.12`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

_No response_

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5-cachyos-lto, NixOS, 25.11 (Xantusia), 25.11.20260113.2c3e5ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - nixpkgs: `/nix/store/g17107z4rly7w13gmcsmy68m2g9vxwqz-source`


### Notify maintainers

@corngood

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481603
