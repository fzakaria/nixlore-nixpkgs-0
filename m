From: "deepmehta11" <deepmehta11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] iravoice: init at 0.7.2
Date: Thu, 30 Jul 2026 01:12:22 +0000
Message-ID: <547269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547269
X-GitHub-Login: deepmehta11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds IraVoice 0.7.2, a proprietary Apple-silicon macOS dictation app, as an `aarch64-darwin` package.

The package fetches the stable signed and notarized DMG, extracts the unchanged `IraVoice.app`, and installs it under `$out/Applications`. It disables fixups to preserve the Developer ID signature. The package is intentionally marked `unfree`, not `unfreeRedistributable`, because the publisher permits mirroring the original DMG but does not grant redistribution rights for a repackaged derivation output.

I am submitting this as the product's maintainer representative. The public distribution permission and product terms are documented at:

- https://iravoice.com/pad/iravoice.xml
- https://iravoice.com/terms

## Verification

- `nixfmt-rfc-style` completed successfully on both changed files.
- `nix-build lib/tests/maintainers.nix --no-out-link` returned `checked-maintainers-success`.
- Evaluation for `aarch64-darwin` produced an `iravoice-0.7.2.drv` with the expected unfree license, platform, and maintainer.
- Nix source prefetch returned `sha256-ZOT+T6mix1NgUwbe8O9uts0bbRL1MMk77MGvPcKSNN0=`.
- The downloaded DMG has SHA-256 `64e4fe4fa9a2c753605306def0ef6eb6cd1b6d12f530c93becc1af3dc29234dd`.
- Copying the app bundle with `cp -R` preserved its signature; `codesign --verify --deep --strict` passed and Gatekeeper reported `Notarized Developer ID`.

## Remaining validation

A full Nix build was not available locally because there was no `aarch64-darwin` Nix builder. This is a draft so Darwin CI or a reviewer with a Darwin builder can provide that final proof before the PR is marked ready.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547269
base-commit: f04ce9f8673f203e3a8c24935553ea6d0d6f2335
