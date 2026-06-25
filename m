From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: forward features into passthru
Date: Thu, 25 Jun 2026 15:32:59 +0000
Message-ID: <535309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535309
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`build.nix` accepted `features` as a parameter but discarded it, never placing it into the derivation's passthru.

The NixOS boot.kernelPackages apply function calls kernel.override() on every evaluation, re-running build.nix from scratch; any features added via `overrideAttrs` were silently lost, causing assertions like `hardware.graphics.enable32Bit` (which checks `kernel.features.ia32Emulation`) to always fail for `linuxManualConfig`-based kernels.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535309
base-commit: ad3d0cd7eb688907d2a978787b8afaaab4a38e75
