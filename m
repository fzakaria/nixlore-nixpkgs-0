From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] rocmPackages: 7.2.3 -> 7.2.4
Date: Sun, 11 Oct 2026 10:33:56 +0000
Message-ID: <572764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking individual commits will help as a large number of version changes are noop's in this update.

Following changes running `nix-shell maintainers/scripts/update.nix --argstr team rocm  --arg keep-going true --argstr max-workers 4`
- bulk updated most packages as noop changes from retagging upstream
- rocm-systems change is limited to `rcomPackages.clr` and `rocmPackages.rocprofiler-sdk` changes visible [here](https://github.com/ROCm/rocm-systems/compare/rocm-7.2.3...rocm-7.2.4).
- changes to `rocmPacakges.migraphx` are [cosmetic](https://github.com/ROCm/AMDMIGraphX/compare/rocm-7.2.3...rocm-7.2.4).
- `rocmPackages.rocmlir` includes a single change visible [here](https://github.com/ROCm/rocMLIR/compare/rocm-7.2.3...rocm-7.2.4).
- found an update for `python3Packages.amd-aiter` that falls outside the scope of a 7.2.4 update and would require at least one additional dependency to be packaged. It was dropped.
- found an update for `rocmPackages.rocm-docs-core` that doesn't fit the 7.2.3 -> 7.2.4 version change so it will be submitted as a separate update
- manually updated `rocmPackages.llvm.llvm` as it has no update script
- reverted update to `rocmPackages.rocm-bandwidth-test` as it's pinned to 6.3.3 and reported as EOL soon in other PR's.
- `rocmPackages.rocprofiler-sdk` was missing the team `meta` tag and needed to be manually triggered. Many of the previous patches were disturbed but upstream changes to `cmake` files. Manually reassembling them ended up merging the `fmt` changes spread across 3 different patch sets.

Release notes: https://rocm.docs.amd.com/en/docs-7.2.4/about/release-notes.html

A step along the way for https://github.com/NixOS/nixpkgs/issues/563157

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572764
base-commit: d45eec03e550479c7712f35c8efe3f251309b01b
