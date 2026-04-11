From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: coreutils
Date: Sat, 11 Apr 2026 05:45:05 +0000
Message-ID: <508849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508849
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

With this `flake.nix`:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/54170c54449ea4d6725efd30d719c5e505f1c10e";
  outputs =
    { nixpkgs, ... }:

    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        localSystem = {
          inherit system;
          gcc =
            let
              arch = "znver5";
            in
            {
              inherit arch;
              tune = arch;
            };
        };
      };
    in
    {
      packages.${system}.default = pkgs.coreutils;
    };
}
```
run `nix build`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```
FAIL: tests/du/deref
====================

FAIL tests/du/deref.sh (exit status: 1)
```
```
FAIL: tests/du/inacc-dir
========================

--- exp	2026-04-11 08:07:08.207136205 +0000
+++ out	2026-04-11 08:07:08.210469675 +0000
@@ -1 +1 @@
-2	a
+18	a
FAIL tests/du/inacc-dir.sh (exit status: 1)
```

### Additional context

Two tests [`tests/du/deref.sh`](https://github.com/coreutils/coreutils/blob/b48ec50b504829d4e643accb4a25b746a7399801/tests/du/deref.sh) and [`tests/du/inacc-dir.sh`](https://github.com/coreutils/coreutils/blob/b48ec50b504829d4e643accb4a25b746a7399801/tests/du/inacc-dir.sh) may fail when [`--option build-dir`](https://nix.dev/manual/nix/2.34/store/types/local-store#store-local-store-build-dir) that defaults to `/nix/var/nix/builds` since https://github.com/NixOS/nix/commit/88b7db1ba455926868dd61f5ea39e454e5fb0433 is mounted on zfs dataset, system load is low and not using [`--cores 1`](https://nix.dev/manual/nix/2.34/command-ref/conf-file#conf-cores) so it might be a race condition.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.20-cachyos-lto, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.17.2) 2.33.3`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`

### Notify maintainers
@dasJ @mdaniels5757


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
GitHub: https://github.com/NixOS/nixpkgs/issues/508849
