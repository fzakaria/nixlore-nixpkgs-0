From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] podman: fix cross compilation build
Date: Fri, 06 Feb 2026 04:25:41 +0000
Message-ID: <471246.r3760717850@nixpkgs.nixlore.dev>
In-Reply-To: <471246@nixpkgs.nixlore.dev>
References: <471246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471246#pullrequestreview-3760717850
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/27405ba05e6a42f5040bd1b884d92b36240ad2a9/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

This pull request only contains a bug fix which means that is is acceptable for releases.

In order to test this pull request, I tried reproducing #467994 using the `release-25.11` branch by doing the following:

1. Create a file named `cross-compiled-podman.nix` that contains the following Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      # This commit is the tip of the release-25.11 branch (at the moment).
      nixpkgsCommit = "1dd650d5e2552690a9821a348c661e64b4a1d68b";
      nixpkgsDirectory = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "0xmmhvgvki2gch5hirqv8n2c6jvzb89ayyvpxy7llkjjjjcfdvx3";
      };
      pkgs = import nixpkgsDirectory { };
    in
    pkgs.pkgsCross.aarch64-multiplatform.podman
    ```
1. Build that Nix expression by running the following command:

    ```bash
    nix-build <path to cross-compiled-podman.nix>
    ```
Following those instructions reproduces the build failure for me. I then followed those same steps to reproduce again, but I used this Nix expression instead:
```nix
# This file is dedicated to the public domain using 🅭🄍1.0:
# <https://creativecommons.org/publicdomain/zero/1.0>.
let
  # This commit is the tip of this pull request’s branch.
  nixpkgsCommit = "bef413e7d1d7079eb009bdea60ad97a3d120d4e3";
  nixpkgsDirectory = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
    sha256 = "09mb0xnshs2ga3714k4nqj1rhgcqgg9ydwacyfrl0fzvgs8hidgv";
  };
  pkgs = import nixpkgsDirectory { };
in
pkgs.pkgsCross.aarch64-multiplatform.podman
```
That expression built successfully for me which indicates that this pull request does indeed fix the relevant bug for the `release-25.11` branch.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471246`
Commit: `bef413e7d1d7079eb009bdea60ad97a3d120d4e3`

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- out-of-tree
- podman
- podman-desktop
- podman.man
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- sh4d0wup

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
