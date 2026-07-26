From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] harper-desktop: init at 2.7.0
Date: Sun, 26 Jul 2026 02:12:11 +0000
Message-ID: <545822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545822
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# harper-desktop: init at 2.6.0

Adds [Harper Desktop](https://writewithharper.com/desktop), a privacy-first,
offline grammar checker that provides system-wide writing suggestions on
macOS.

This is separate from the existing `harper` CLI/LSP package. It packages
upstream's signed universal DMG and installs the application bundle unchanged.
`dontFixup` is intentional: modifying the bundle would invalidate its Developer
ID signature and could destabilize its macOS Accessibility identity and
permissions.

The upstream executable remains universal and contains both `arm64` and
`x86_64` slices.

Assisted-by: OpenAI Codex (gpt-5.6-sol)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

## Validation

- `nix-shell --run treefmt` completed with no changes.
- `./ci/nixpkgs-vet.sh master` reported `Validated successfully`.
- `nixpkgs-review rev HEAD` built the single impacted package successfully.
- `nix-build -A harper-desktop` succeeded on `aarch64-darwin`.
- The fetched DMG matches the declared hash.
- The built application reports version `2.6.0`.
- `codesign --verify --deep --strict` succeeds for the built application.
- The executable contains both `arm64` and `x86_64` slices.
- The built bundle is byte-for-byte identical to the upstream-installed
  bundle.

## New package review

### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `aarch64-darwin`
- [x] application functionality tested on `aarch64-darwin`
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is not applicable because this package installs a macOS application bundle
- [x] build-time-only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched from an official location
- [x] `fetchurl` is appropriate for the official binary release asset
- [x] the motives for the signed-binary packaging choice are documented
- [x] the list of `phases` is not overridden
- [x] `installPhase` starts with `runHook preInstall` and ends with `runHook postInstall`
- [x] no patches are included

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
GitHub: https://github.com/NixOS/nixpkgs/pull/545822
base-commit: c19bef392dec3a8bfd60dbd1f4013233b8af9cf5
