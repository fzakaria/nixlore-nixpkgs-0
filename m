From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libredwg: security issues < 0.14
Date: Sat, 31 Oct 2026 10:50:42 +0000
Message-ID: <581333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581333
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3257)

## [CVE-2026-62250](https://tracker.security.nixos.org/suggestions/by-id/64532) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-62250))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**LibreDWG: unbounded allocation in pre-R13 DWG entity decoding**
LibreDWG is a free C library to read and write DWG files. Prior to 0.14.8413, a crafted pre-R13 DWG can make `decode_preR13_entities()` in `src/decode.c` enter a nonterminating loop that allocates a new object each iteration. `decode_preR13` in `src/decode_r11.c` computes `size` from the raw file-controlled `entities_start` and `entities_end` header bounds; the callee clamps `end` to `dat->size` but never recalculates `size`. At `end` of input, `bit_read_RC` and `bit_read_RS` stop advancing `dat->byte`, the overflow guard fails because `end` equals `dat->size`, and the no-advance check compares against `oldpos` saved before the loop instead of the previous iteration. This leaves repeated allocation of `dwg->object` entries until allocation fails or the process is OOM-killed, not merely a constant-memory CPU hang. The defect remains after the clamping and no-progress changes associated with the earlier issue 1131. Applications and tools calling `dwg_read_file()` on untrusted files, including `dwg2dxf`, `dwgread` and `dwg2svg`, can suffer denial of service when a user or automated pipeline opens a malformed file; no attacker credentials are required. This issue is fixed in repository nightly version 0.14.8413.

### References

- [https://github.com/LibreDWG/libredwg/security/advisories/GHSA-7625-26gc-xqvp](https://github.com/LibreDWG/libredwg/security/advisories/GHSA-7625-26gc-xqvp) (`x_refsource_CONFIRM`)
- [https://github.com/LibreDWG/libredwg/issues/1131](https://github.com/LibreDWG/libredwg/issues/1131) (`x_refsource_MISC`)
- [https://github.com/LibreDWG/libredwg/commit/4e14952c43be5b8feff6e54a61af3425d6ca95a4](https://github.com/LibreDWG/libredwg/commit/4e14952c43be5b8feff6e54a61af3425d6ca95a4) (`x_refsource_MISC`)
- [https://github.com/LibreDWG/libredwg/releases/tag/0.14.8413](https://github.com/LibreDWG/libredwg/releases/tag/0.14.8413) (`x_refsource_MISC`)

## [CVE-2026-54610](https://tracker.security.nixos.org/suggestions/by-id/63967) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-54610))

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**LibreDWG: const-input mutation and crash in bit_TV_to_utf8 error handling**
LibreDWG is a free C library to read and write DWG files. Prior to 0.14, `bit_TV_to_utf8()` in `src/bits.c` can write to the caller-provided `src` buffer despite accepting const input. On an `iconv()` error other than `E2BIG`, the function frees its output buffer and passes the original input alias to `bit_u_expand()`, which expands or shrinks Unicode and multibyte escape sequences in place. If the input is a string literal, read-only mapping, or other immutable buffer, the write can cause a segmentation fault and denial of service; mutable caller-owned input can be unexpectedly modified before being returned. This affects applications that expose the conversion API to untrusted input under those conditions. Direct file-triggered exploitability through normal DWG decode/export paths remains unconfirmed because many TV strings are heap allocated by bit_read_TV(). This issue is fixed in version 0.14.

### References

- [https://github.com/LibreDWG/libredwg/security/advisories/GHSA-5p98-8245-6hxq](https://github.com/LibreDWG/libredwg/security/advisories/GHSA-5p98-8245-6hxq) (`x_refsource_CONFIRM`)
- [https://github.com/LibreDWG/libredwg/commit/08c034a224a4e9512b1cd62e74b5cf081a4cfa89](https://github.com/LibreDWG/libredwg/commit/08c034a224a4e9512b1cd62e74b5cf081a4cfa89) (`x_refsource_MISC`)
- [https://github.com/LibreDWG/libredwg/releases/tag/0.14](https://github.com/LibreDWG/libredwg/releases/tag/0.14) (`x_refsource_MISC`)
- [https://github.com/user-attachments/files/28631091/libredwg-bit-tv-to-utf8-submission.tar.gz](https://github.com/user-attachments/files/28631091/libredwg-bit-tv-to-utf8-submission.tar.gz) (`x_refsource_MISC`)

## Affected packages

- `libredwg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libredwg+in%3Atitle+-%3E+in%3Atitle))
  - 0.14@master
  - 0.13.4.8200@release-26.05
- `python313Packages.libredwg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.libredwg+in%3Atitle+-%3E+in%3Atitle))
  - 0.14@master
  - 0.13.4.8200@release-26.05
- `python314Packages.libredwg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.libredwg+in%3Atitle+-%3E+in%3Atitle))
  - 0.14@master
  - 0.13.4.8200@release-26.05

## Affected package maintainers

@thorstenweber83

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581333
