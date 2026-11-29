From: "ShellWen" <ShellWen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdePackages.ark: add pkg-config to enable Zstd, LZMA, and XZ in zip
Date: Sun, 29 Nov 2026 21:52:32 +0000
Message-ID: <595246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595246
X-GitHub-Login: ShellWen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `pkg-config` to `extraNativeBuildInputs` in `kdePackages.ark`.

### Motivation

Ark's `cmake/modules/FindLibZip.cmake` only sets `LibZip_VERSION` via `pkg-config`:

```cmake
find_package(PkgConfig)
pkg_check_modules(PC_LIBZIP QUIET libzip)

set(LibZip_VERSION ${PC_LIBZIP_VERSION})
```

Without `pkg-config` in `nativeBuildInputs`, CMake still finds `libzip` but leaves `LibZip_VERSION` empty, so `plugins/libzipplugin/CMakeLists.txt` evaluates the version check to false and omits `Zstd`, `LZMA`, and `XZ` from `kerfuffle_libzip.json` (even though `libzip` is built with Zstd and LZMA support and `libzipplugin.cpp` already compiles those branches in):

```cmake
if(LibZip_VERSION VERSION_GREATER_EQUAL "1.8.0")
    set(ZIP_CM_ZSTD_JSON_LINE "\"Zstd\": \"Zstd\",")
    set(ZIP_CM_LZMA_JSON_LINE "\"LZMA\": \"LZMA\",")
    set(ZIP_CM_XZ_JSON_LINE "\"XZ\": \"XZ\",")
endif()
```

### Verification

Before:
```text
-- Could NOT find PkgConfig (missing: PKG_CONFIG_EXECUTABLE)
-- Found LibZip: /nix/store/rm7q515zf8cgvxf881k2pvm5v69lc96b-libzip-1.11.4/lib/libzip.so (Required is at least version "1.3.0")
```

After:
```text
-- Found PkgConfig: /nix/store/pwb58krz8i9lh9dhgi3nzp046abawapl-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found LibZip: /nix/store/m3sfk9czv0ss356sbkg3hhw4163636wb-libzip-1.11.4/lib/libzip.so (found suitable version "1.11.4", minimum required is "1.3.0")
```

Verified that `kerfuffle_libzip.so` now embeds `Zstd`, `LZMA`, and `XZ` in its `CompressionMethods` metadata, and checked formatting with `nixfmt --check`.

### AI disclosure

Antigravity (Gemini 4 Neon) assisted with diagnosing the root cause, editing `pkgs/kde/gear/ark/default.nix`, running the local build/metadata verification, and drafting this PR description. All changes, build logs, and this description were reviewed and confirmed manually before submission.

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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595246
base-commit: 374677f8d2f67bbcb150ec1f6630596f180e7a8f
