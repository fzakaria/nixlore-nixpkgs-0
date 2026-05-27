From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libredwg: 0.13.3 -> 0.13.4.8200 [backport release-25.11]
Date: Wed, 27 May 2026 23:21:54 +0000
Message-ID: <525062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525062
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Backport of #525031 to release-25.11.

Update libredwg to latest pre-release 0.13.4.8200 to fix 8 security vulnerabilities:

- **CVE-2026-9500**: heap-buffer-overflow in `decode.c` (`decompress_R2004_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1003), fixes #524384
- **CVE-2026-9501**: heap-buffer-overflow in `decode.c` (`read_2004_compressed_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1004), fixes #524385
- **CVE-2026-9502**: heap-buffer-overflow in `decode.c` (`decompress_R2004_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1005), fixes #524380
- **CVE-2026-9503**: heap-buffer-overflow in `decode.c` (`decompress_R2004_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1006), fixes #524381
- **CVE-2026-9504**: null pointer dereference in `dwggrep.c` (`main`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1007), fixes #524382
- **CVE-2026-9529**: heap-buffer-overflow in `decode.c` (`decompress_R2004_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1009), fixes #524788
- **CVE-2026-9530**: heap-buffer-overflow in `decode.c` (`read_2004_compressed_section`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1010), fixes #524773
- **CVE-2026-9605**: heap-buffer-overflow in `bits.c` (`bit_read_RC`) — [upstream](https://github.com/LibreDWG/libredwg/issues/1011), fixes #524780

release-25.11 had 0.13.3 so the cherry-pick from master required manual conflict resolution (version and hash lines).

## Test plan

- [x] `nix-build` and PoC verification done on master PR (#525031)
- [ ] nixpkgs-review on this backport

cc @NixOS/security

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525062
base-commit: 88298d63464d5002432c19473b3b83eacac70c10
