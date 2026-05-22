From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] minimal-bootstrap: trim static outputs
Date: Fri, 22 May 2026 02:57:00 +0000
Message-ID: <522894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522894
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.5-high. Follow up to #514298

Trim the static tool outputs used by `minimal-bootstrap` and split the aggregate test so static-tool changes can be verified without always rebuilding unrelated compiler checks.

The static bootstrap tools were carrying unused installed files and, in a few cases, large build/runtime references that are not consumed by the stage0 bootstrap path. This PR prunes documentation, locale data, headers, libraries, helper binaries, and duplicate binaries where they are not needed; makes `xz-static` actually static; prevents `patchelf-static` from retaining the bootstrap compiler reference; and removes the empty `coreutils-static` `share` directory left after documentation pruning.

Measured against `upstream/staging` on `x86_64-linux`:

| measurement | before | after | reduction |
|---|---:|---:|---:|
| stage0 `initialPath` unique NAR-size closure | 395.250 MiB | 212.709 MiB | -182.541 MiB (-46.2%) |

The aggregate row was measured by realizing the direct `pkgs/stdenv/linux/stage0.nix` import and summing the NAR sizes of the recursive closure:

```sh
nix path-info -rs $(nix build --no-link --print-out-paths --impure --expr 'let pkgs = import ./. { system = "x86_64-linux"; }; stage0 = import ./pkgs/stdenv/linux/stage0.nix { localSystem = pkgs.stdenv.hostPlatform; inherit (pkgs) config lib; bootstrapFiles = null; }; in stage0.initialPath') | awk '{s += $2} END {printf "%.3f MiB\n", s / 1024 / 1024}'
```

That aggregate value was reproduced at PR head `0e0ec4db091a`. The current package table below includes the later small direct-output trims as well; re-running the aggregate measurement at the current head would require realizing `compilerPackage` from `stage0.initialPath`.

Per-package closure deltas:

| package | before | after | reduction |
|---|---:|---:|---:|
| `patchelf-static` | 167.634 MiB | 1.225 MiB | -166.409 MiB |
| `xz-static` | 26.517 MiB | 0.277 MiB | -26.239 MiB |
| `bash-static` | 9.643 MiB | 1.333 MiB | -8.310 MiB |
| `binutils-static` | 42.482 MiB | 21.093 MiB | -21.389 MiB |
| `gawk-static` | 6.001 MiB | 1.549 MiB | -4.453 MiB |
| `findutils-static` | 2.830 MiB | 0.592 MiB | -2.237 MiB |
| `gnumake-static` | 0.963 MiB | 0.325 MiB | -0.638 MiB |
| `diffutils-static` | 0.896 MiB | 0.661 MiB | -0.235 MiB |
| `gnugrep-static` | 0.546 MiB | 0.381 MiB | -0.165 MiB |
| `bzip2-static` | 0.665 MiB | 0.159 MiB | -0.505 MiB |
| `gnutar-static` | 3.772 MiB | 0.826 MiB | -2.946 MiB |
| `gzip-static` | 0.249 MiB | 0.175 MiB | -0.073 MiB |
| `gnused-static` | 0.480 MiB | 0.276 MiB | -0.204 MiB |
| `gnupatch-static` | 0.273 MiB | 0.241 MiB | -0.032 MiB |
| `coreutils-static` | 2,250,112 B | 2,249,944 B | -168 B |

Validation performed:

- [x] `nix-build -A minimal-bootstrap.test`
- [x] `nix-build -A minimal-bootstrap.test --argstr system i686-linux`
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] i686-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/522894
base-commit: 885846cc5992c9e78e3e388d9ab0f69cef8d17a9
