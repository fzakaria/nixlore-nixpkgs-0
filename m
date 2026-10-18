From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] memogram: 0.5.0 -> 26.10.0
Date: Sun, 18 Oct 2026 13:13:29 +0000
Message-ID: <575603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575603
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched to calendar versioning (`YY.MM.N`) and release tags no longer carry a `v` prefix. This updates the package to 26.10.0 and adapts the packaging to the new scheme.

- `tag = finalAttrs.version`: the new tags have no `v` prefix.
- `buildGo127Module`: `go.mod` requires Go 1.27.2, while the default `buildGoModule` is on Go 1.26.
- `ldflags`: memogram refuses to start unless `internal/version.Version` matches its `YY.MM.N` scheme, and a build without VCS metadata cannot derive it. Without the flag the binary exits 1 with `invalid build version ""`.
- `__structuredAttrs = true` for the new top-level package.
- `checkPhase`: mirrors the default one but tests every package instead of only `subPackages`, covering the unit and release-script tests; `gitMinimal` is needed for the latter.
- `meta.changelog`: canonical `/releases/tag/<tag>` URL.

Upstream release notes: https://github.com/usememos/telegram-integration/releases/tag/26.10.0

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Automation disclosure

This change was produced with the help of an LLM-based coding agent, recorded in the commit as:

    Assisted-by: pi 1.3.0 (deepseek-flash)

Version and hashes were updated with `nix-update` (exempt community automation). Verification before submission: `nix-build -A memogram` runs the full upstream test suite, where all five Go packages pass and `TestMemosIntegration` self-skips without `MEMOS_TEST_URL`, and `memogram --version` reports `memogram 26.10.0 (commit unknown)`.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575603
base-commit: 4421cb095aebe494a5acf015100da20268c3bf0c
