From: "compguy284" <compguy284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] efibootmgr: fix setting boot order with orphaned entries
Date: Wed, 11 Mar 2026 01:44:59 +0000
Message-ID: <498696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498696
X-GitHub-Login: compguy284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
Some firmware adds entries to BootOrder that don't have corresponding Boot#### variables. This caused a fatal error when using `efibootmgr -o` to set the boot order. This applies the upstream patch from [rhboot/efibootmgr#228](https://github.com/rhboot/efibootmgr/pull/228) to downgrade the error to a warning, so users can still manage the boot order in this case.

This was needed on my system after #409409 

## Test plan
- [x] Built the package locally
- [x] Verified `efibootmgr -o` succeeds with orphaned boot entries in the boot order

---
GitHub: https://github.com/NixOS/nixpkgs/pull/498696
base-commit: 147eb7e2151ecd98324d12c9cb56c0efef4dbf83
