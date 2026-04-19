From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgphoto2 missing null termination in ptp_unpack_Canon_FE() filename buffer in ptp-pack.c
Date: Sun, 19 Apr 2026 15:25:59 +0000
Message-ID: <511450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511450
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40334](https://nvd.nist.gov/vuln/detail/CVE-2026-40334)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1181)
- affected package maintainers: cc @jcumming

## Description

libgphoto2 is a camera access and control library. In versions up to and including 2.5.33, a missing null terminator exists in ptp_unpack_Canon_FE() in camlibs/ptp2/ptp-pack.c (line 1377). The function copies a filename into a 13-byte buffer using strncpy without explicitly null-terminating the result. If the source data is exactly 13 bytes with no null terminator, the buffer is left unterminated, leading to out-of-bounds reads in any subsequent string operation. Commit 259fc7d3bfe534ce4b114c464f55b448670ab873 patches the issue.

## References

- [https://github.com/gphoto/libgphoto2/security/advisories/GHSA-ph87-cc3j-c6hm](https://github.com/gphoto/libgphoto2/security/advisories/GHSA-ph87-cc3j-c6hm) (`x_refsource_CONFIRM`)
- [https://github.com/gphoto/libgphoto2/commit/259fc7d3bfe534ce4b114c464f55b448670ab873](https://github.com/gphoto/libgphoto2/commit/259fc7d3bfe534ce4b114c464f55b448670ab873) (`x_refsource_MISC`)

**3.5 LOW** | CVSS:3.1/AV:P/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `libgphoto2` (2.5.32@nixos-25.11, 2.5.33@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511450
