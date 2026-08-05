From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "linux: add MODULE_DECOMPRESS to common-config.nix"
Date: Wed, 05 Aug 2026 05:43:07 +0000
Message-ID: <549398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549398
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the `ena` external module, which just has this `xz` command in its `installPhase` for compressing its module: `xz $dest/ena.ko`

Looks like `xz` wants to use crc64 by default but the kernel can only do crc32. So enabling the kernel-side decompression breaks any modules built with crc64. Obviously in `ena`'s case, that's pretty trivial to fix by just adding a CLI argument to it. But I'm not sure there's any way we could fix it in the general case for all modules, so we probably just need to go through all our module packages, find any that are broken, and manually fix all of them. Until someone's taken the time to do that, we should just revert.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549398
base-commit: 868012a2a60129a7dc461d25871a58e79157c9b3
