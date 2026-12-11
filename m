From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: remove unused patches and other files
Date: Fri, 11 Dec 2026 02:53:30 +0000
Message-ID: <600599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600599
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211025330.JxGzTtFfEF-IL3pvhU6dD8Xa7crfFlKnm3EyZiy2JPY@z>

A bunch of patches in nixpkgs are not referenced anywhere, as the nix expression that used to reference them was changed.

## Info

| File | Added in | Last reference removed in |
|---|---|---|
| thunderbird/`0001-Implemented-char_traits-for-SEXP-octet_t.patch` | 34b5b9a5fe29 thunderbird: fix darwin build (2024-12-30) | 21e867c31050 thunderbird-140-unwrapped: 140.3.0esr -> 140.4.0esr (2025-10-19) |
| thunderbird/`0001-Removed-lookup-against-basic_string-uint8_t.patch` | 34b5b9a5fe29 thunderbird: fix darwin build (2024-12-30) | 21e867c31050 thunderbird-140-unwrapped: 140.3.0esr -> 140.4.0esr (2025-10-19) |
| avalonia/`nuget-packages.json` | 3aad599551b6 avalonia: init at 11.0.10 (2024-09-07) | **Never referenced.** ||
| dim/`relative-paths.diff` | 10bb09d36cdb dim: init at unstable-2023-12-29 (2024-02-16) | e9970300fc9c dim: 0-unstable-2023-12-29 -> 0-unstable-2025-09-21 (2025-11-27) |
| freedv/`no-framework.patch` | 3587eb72e474 freedv: 1.9.9.2 -> 2.0 (2025-06-09) | d5cb1535ebc4 freedv: 2.2.1 -> 2.3.1 (2026-07-06) |
| libxslt/`new-unified-atype-extra.patch` | 6fe92b481320 libxslt: Fix three security issues (2025-06-18), at `pkgs/development/libraries/libxslt/`. Moved to by-name in e0d5027e8873 (2025-10-05). | d462677dc758 libxslt: remove broken patch (2025-09-20). The by-name move was on a parallel branch and still carried the reference. It was finally dropped when the merge fb73ccd10d57 (Merge origin/staging-next into staging, 2025-10-07) resolved the conflict. |
| qrupdate/`disable-aarch64-single-precision-tests.patch` | e6cb86cbe047 qrupdate: skip single-precision QR-update tests on aarch64-linux (2026-05-09) | 3709987d4a25 qrupdate: fix test failures on aarch64-linux (2026-05-16) |
| rdpgw/`go-sum.patch` | 8acfa0cc2330 rdpgw: init at 2.2.0 (2026-01-29) | 2472f8f39e8a rdpgw: 2.2.0 -> 3.0.0 (2026-11-15) |
| cpython/3.14/`CVE-2025-4516.patch` | eda65094fb6a python313Packages.aiodns: 3.3.0 -> 3.4.0 (2025-05-16). It looks like it was committed by accident alongside an unrelated bump. (Noticed by [a commenter](https://github.com/NixOS/nixpkgs/pull/408185#discussion_r2384261474)) | **Never referenced.** |
| patool/`fix-rar-detection.patch` | 5a55fd0dc013 patool: 2.4.0 -> 3.1.0 (2024-12-29) | 0235c3f34bb3 patool: 3.1.0 -> 4.0.1 (2025-05-21) |
| python-u2flib-server/`cryptography-37-compat.patch` | 7be2ba708efe python310Packages.python-u2flib-server: init at 5.0.1 (2023-05-08) | bc3b386ab412 python3Packages.python-u2flib-server: drop (2025-11-08). This commit deleted the package but left the patch behind. |
| python3-sipsimple/`pjsip-0001-NEON.patch` | 045b6b3da2fc python3Packages.sipsimple: Fix build on aarch64 (2025-08-12), under `sipsimple/`. Renamed in 1b6bf4b9aacc (2026-01-05). | aedd84ce83dd python3Packages.python3-sipsimple: 5.3.3.2 -> 5.6.2 (2026-10-21) |
| python3-sipsimple/`pjsip-0002-RISC-V.patch` | 045b6b3da2fc python3Packages.sipsimple: Fix build on aarch64 (2025-08-12), under `sipsimple/`. Renamed in 1b6bf4b9aacc (2026-01-05). | aedd84ce83dd python3Packages.python3-sipsimple: 5.3.3.2 -> 5.6.2 (2026-10-21) |
| requests/`ca-load-regression.patch` | 633d642f4672 python312Packages.requests: fix ca loading regression in 2.32.3 (2024-07-23) | 6f7a2188aa75 python3Packages.requests: 2.32.4 -> 2.32.5 (2025-08-23) |
| rocm-modules/7/rocblas/`hiplaslt-unstable-compat.patch` | b592c8b91213 rocmPackages: 6.3.3 -> 6.4.2 (2025-09-12), at `rocm-modules/rocblas/`. Moved into `7/` in 0b19ddd489db (2026-10-19). | fc1f8110e84b rocmPackages: 6.4.3 -> 7.0.1 (2025-09-17). So the reference was already gone before the move. |
| rocm-modules/10/rocblas/`hiplaslt-unstable-compat.patch` | Copied from `7/` in fdc4cecfff6c rocmPackages_10: duplicate all packages creating a synthetic start (2026-10-24). Originally added in b592c8b91213 rocmPackages: 6.3.3 -> 6.4.2 (2025-09-12). | fc1f8110e84b rocmPackages: 6.4.3 -> 7.0.1 (2025-09-17). It was never referenced in `10/`. |
| nodejs/`deprecate-http2-priority-signaling.patch` | 7d59736e284f nodejs: use more shared libs (2025-04-24) | 3f606b755e41 nodejs_20: drop (2026-07-13) |

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600599
base-commit: 12d6071bc966ab169275bb16522ba27fc86b41fc
