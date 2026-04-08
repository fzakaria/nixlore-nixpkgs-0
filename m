From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyLoad has an incomplete fix for CVE-2026-33509: unprotected storage_folder enables arbitrary file write to Flask session store and code execution
Date: Wed, 08 Apr 2026 12:21:38 +0000
Message-ID: <507907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507907
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35464](https://nvd.nist.gov/vuln/detail/CVE-2026-35464)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0987)
- affected package maintainers: cc @ruby0b

## Description

pyLoad is a free and open-source download manager written in Python. The fix for CVE-2026-33509 added an ADMIN_ONLY_OPTIONS set to block non-admin users from modifying security-critical config options. The storage_folder option is not in this set and passes the existing path restriction because the Flask session directory is outside both PKGDIR and userdir. A user with SETTINGS and ADD permissions can redirect downloads to the Flask filesystem session store, plant a malicious pickle payload as a predictable session file, and trigger arbitrary code execution when any HTTP request arrives with the corresponding session cookie. This vulnerability is fixed with commit c4cf995a2803bdbe388addfc2b0f323277efc0e1.

## References

- [https://github.com/pyload/pyload/security/advisories/GHSA-4744-96p5-mp2j](https://github.com/pyload/pyload/security/advisories/GHSA-4744-96p5-mp2j) (`x_refsource_CONFIRM`)
- [https://github.com/pyload/pyload/security/advisories/GHSA-r7mc-x6x7-cqxx](https://github.com/pyload/pyload/security/advisories/GHSA-r7mc-x6x7-cqxx) (`x_refsource_MISC`)
- [https://github.com/pyload/pyload/commit/c4cf995a2803bdbe388addfc2b0f323277efc0e1](https://github.com/pyload/pyload/commit/c4cf995a2803bdbe388addfc2b0f323277efc0e1) (`x_refsource_MISC`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `pyload-ng` (0.5.0b3.dev88@nixos-25.11, 0.5.0b3.dev88@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507907
