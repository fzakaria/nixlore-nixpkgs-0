From: "wakitzinho" <wakitzinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] rufix: init at 0.2.0
Date: Fri, 04 Dec 2026 13:34:22 +0000
Message-ID: <597505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597505
X-GitHub-Login: wakitzinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [Rufix](https://github.com/LarpEnterprises/rufix) 0.2.0, a clean-room Linux Rufus-like bootable Windows USB creator with a built-in unattended setup generator and a GPUI desktop app. Packages both `rufix` (CLI/core) and `rufix-gui` from the release tag `v0.2.0`.

## Things to note

- The GUI is a workspace member, so the derivation builds with `--workspace` and installs `rufix-gui` from Cargo's target directory (`cargoInstallHook` only installs the root crate).
- Both binaries are wrapped with the external disk/ISO tools they exec at runtime (`util-linux`, `dosfstools`, `ntfs3g`, `wimlib`, `p7zip`, `cdrtools`, `ms-sys`, `syslinux`, `grub2`, …). GPUI's lazily `dlopen`ed Wayland/Vulkan libraries are added to `LD_LIBRARY_PATH`.
- The desktop entry and hicolor icons from the upstream packaging directory are installed.
- Hardware and QEMU/ram-disk tests are `#[ignore]` upstream; the normal workspace tests (including the ISO/WIM ones using `mkisofs`, `7z` and `wimlib-imagex`) pass in the Nix build.
- Added myself (`wakitzinho`) as maintainer and a `nix-update-script` passthru for future version bumps.

## Local verification

- `nix build --file <nixpkgs> rufix` builds and runs all tests successfully.
- `nix fmt pkgs/by-name/ru/rufix/package.nix` is clean.
- `versionCheckHook` install check passes; `rufix --version`, `hash` and `wue` smoke tests pass from the built output.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597505
base-commit: 689c56e526d0cd33863257001e253b05b4faa247
