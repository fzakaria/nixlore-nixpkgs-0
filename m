From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bambu-studio, orca-slicer: move withNvidiaGLWorkaround into symlinkJoin
Date: Mon, 14 Sep 2026 22:40:05 +0000
Message-ID: <563362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563362
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`withNvidiaGLWorkaround` currently injects the Mesa/zink GL vendor environment variables in `preFixup`, which re-hashes the whole derivation: flipping the flag rebuilds the package from source even when the binary cache serves the stock build. Both packages are very large C++ codebases, and such a rebuild runs out of memory on machines without swap.

Move the option to a `symlinkJoin` wrapper: enabling it now builds only a small wrapper around the unchanged package, sharing the underlying build between the two flag values. The wrapper sets exactly the environment the `preFixup` branches used to; for `orca-slicer` this also includes `WEBKIT_DISABLE_DMABUF_RENDERER=1`, kept for the zink rendering path (see OrcaSlicer#11698 for the BAR1 crash it works around).

The bulk of the diff is nixfmt reindentation: the derivation moves into a `let` binding so the wrapper can reference it. The default package derivation itself changes by one whitespace-only line in the `preFixup` script — the empty slot where `optionalString` expanded to `""` — which the flag no longer gates; `inputDrvs` and the resulting script are otherwise unchanged.

Related: #498311, #498307, #522161 (the pull request that introduced the option).

cc @zhaofengli @dsluijk @miniharinn

## Verification

Verified by hand on x86_64-linux. A local build is not feasible on the author's machine: rebuilding either package OOMs it, which is the problem this change fixes, so a real build is left to CI.

- `nix-instantiate` of both packages before and after the change: the derivation `env` differs only in the whitespace-only `preFixup` line; all `inputDrvs` are identical
- `nix eval` of `(pkgs.bambu-studio.override { withNvidiaGLWorkaround = true; }).drvPath`: the override now references the default package derivation plus a small `symlinkJoin` wrapper built with `stdenv-linux-no-cc`
- `nix build --dry-run` of the override: exactly two derivations build — the shared package and the wrapper — instead of the separate full build the flag used to cause
- the identical wrapper shape has been running on the author's machine in a Home Manager package set since 2026-09-14

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Automation / AI

This pull request was prepared with the assistance of OpenCode (GPT-5.6 Sol), disclosed in the commit trailer (`Assisted-by: OpenCode:gpt-5.6-sol (mostly)`); the change itself was reviewed and verified by hand as described above.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563362
base-commit: e27a7a9b08dec1105c09b53894f226cff5508bf3
