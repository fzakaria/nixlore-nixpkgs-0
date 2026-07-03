From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lean4: 4.30.0 -> 4.31.0
Date: Fri, 03 Jul 2026 06:02:11 +0000
Message-ID: <538035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538035
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As https://github.com/leanprover/lean4/pull/13196 has landed upstream, it appears that we no longer need to patch CMakeLists.txt for mimalloc. This is marked as a draft because I'm not entirely confident `-DFETCHCONTENT_SOURCE_DIR_MIMALLOC=${finalAttrs.mimalloc-src}` is correct. I tried to set it to `/dev/null` and that builds too...

We also patch ProofWidgets to build all submodules. Without this, building leanPackages.mathlib fails:
```
✖ [280/8555] Building ProofWidgets.Component.RefreshComponent
error: permission denied (error code: 13)
  file: /nix/store/pc6dfbfi22wm8ijv8lnwidwxcwwn56f6-lean4-proofwidgets-0.0.102-unstable-2026-06-15/.lake/build/ir/ProofWidgets/Component/RefreshComponent.setup.json
```
This PR is co-authored by @i-love-lean who ran the update script and did initial testing and fixing.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538035
base-commit: d0cf5f1e17693e2a4e9a64d7429439a605279190
