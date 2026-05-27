From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libredwg: 0.13.4 -> 0.13.4.8200
Date: Wed, 27 May 2026 22:02:01 +0000
Message-ID: <525031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525031
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update libredwg to latest pre-release 0.13.4.8200 to fix 8 security vulnerabilities:

- **CVE-2026-9500**: heap-buffer-overflow in `decode.c` (`decompress_R2004_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1003), fixes #524384
- **CVE-2026-9501**: heap-buffer-overflow in `decode.c` (`read_2004_compressed_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1004), fixes #524385
- **CVE-2026-9502**: heap-buffer-overflow in `decode.c` (`decompress_R2004_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1005), fixes #524380
- **CVE-2026-9503**: heap-buffer-overflow in `decode.c` (`decompress_R2004_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1006), fixes #524381
- **CVE-2026-9504**: null pointer dereference in `dwggrep.c` (`main`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1007), fixes #524382
- **CVE-2026-9529**: heap-buffer-overflow in `decode.c` (`decompress_R2004_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1009), fixes #524788
- **CVE-2026-9530**: heap-buffer-overflow in `decode.c` (`read_2004_compressed_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1010), fixes #524773
- **CVE-2026-9605**: heap-buffer-overflow in `bits.c` (`bit_read_RC`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1011), fixes #524780

All CVEs were fixed upstream on the main branch through a significant refactoring of the R2004 decompressor. Individual backports to 0.13.4 were not feasible due to the extent of the changes, so this updates to the latest pre-release which includes all fixes.

## Verification

- Package builds successfully
- PoC files from CVE reports that previously triggered SIGABRT/SIGSEGV now exit cleanly

## Test plan

- [x] `nix-build` succeeds for libredwg
- [x] PoC files for CVE-2026-9501, CVE-2026-9502, CVE-2026-9504 verified fixed
- [ ] FreeCAD build (reverse dependency via libredwg) — to be verified

cc @NixOS/security

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525031
base-commit: 59d67551e6e76dc713f6690e2cd5bb12224cd89b
