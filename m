From: "glamberson" <glamberson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lamboot: init at 0.16.5
Date: Mon, 06 Jul 2026 16:51:48 +0000
Message-ID: <539012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539012
X-GitHub-Login: glamberson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `lamboot`, a memory-safe UEFI bootloader for Linux written in Rust (native PE loader, native ext4/xfs/zfs read backends, Boot Loader Specification discovery, TPM measurements, structured trust-evidence log).

This packages the upstream **prebuilt, Secure Boot-signed** `-bin` release artifact (`sourceProvenance = [ binaryNativeCode ]`), rather than building from source, for two reasons documented in the derivation:
- the `.efi` targets `x86_64-unknown-uefi`, which currently needs a **nightly** toolchain (`-Z build-std`) that isn't available in the nixpkgs build environment; and
- the shipped binary is signed with the project's private Secure Boot keys, which cannot be reproduced downstream.

This is the same stance as the project's Arch (`lamboot-bin`), openSUSE (OBS), and apt channels. The package never writes the ESP: `lamboot-install` deploys to the ESP as an explicit user step.

###### Things done

- Built on x86_64-linux (NixOS 25.11): `nix-build` succeeds, `result/bin/lamboot-install --version` prints `lamboot-install 0.16.5`, signed `.efi` staged intact (`dontStrip`/`dontPatchELF`).
- `__structuredAttrs = true;` set (nixpkgs-vet NPV-166).
- `nixfmt-rfc-style` clean.
- New leaf package under `pkgs/by-name/la/lamboot/`; maintainer added.
- It is free software (MIT OR Apache-2.0), so ofborg can build it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539012
base-commit: 03b1e08697269d34dd1074ddc429555f77416f46
