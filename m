From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: security issues < 9.12.0
Date: Thu, 13 Aug 2026 07:32:29 +0000
Message-ID: <552162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552162
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2404)

## [CVE-2026-73249](https://nvd.nist.gov/vuln/detail/CVE-2026-73249)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**calibre Content Server `/book-update-annotations` Missing Write Authorization Check Allows Unauthorized Annotation Modification**
calibre is an e-book manager. Prior to 9.12.0, the calibre Content Server endpoint POST /book-update-annotations/{library_id}/{book_id}/{fmt} in src/calibre/srv/books.py omits needs_db_write=True, causing Router.dispatch() to skip ctx.check_for_write_access() before update_annotations() passes attacker-controlled JSON to db.merge_annotations_for_book(), which allows a readonly user or an anonymous user on an unauthenticated deployment to persist unauthorized book annotation changes. This issue is fixed in version 9.12.0.

### References

- [https://github.com/kovidgoyal/calibre/security/advisories/GHSA-5x64-w63v-x2g6](https://github.com/kovidgoyal/calibre/security/advisories/GHSA-5x64-w63v-x2g6) (`x_refsource_CONFIRM`)
- [https://github.com/kovidgoyal/calibre/commit/71295e8b62801e1ccecaa4fac47e6942f11cfe1e](https://github.com/kovidgoyal/calibre/commit/71295e8b62801e1ccecaa4fac47e6942f11cfe1e) (`x_refsource_MISC`)
- [https://github.com/kovidgoyal/calibre/releases/tag/v9.12.0](https://github.com/kovidgoyal/calibre/releases/tag/v9.12.0) (`x_refsource_MISC`)

### Affected packages

- `calibre` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+calibre+in%3Atitle+-%3E+in%3Atitle))
  - 9.10.0@nixos-26.05
  - 9.10.0@nixos-unstable
- `pkgsRocm.calibre` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.calibre+in%3Atitle+-%3E+in%3Atitle))
  - 9.10.0@nixos-26.05
  - 9.10.0@nixos-unstable
Affected package maintainers: cc @sempiternal-aurora, @pSub

## [CVE-2026-73248](https://nvd.nist.gov/vuln/detail/CVE-2026-73248)

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**calibre: Bypass of Python template restrictions via nested `template()` leading to RCE**
calibre is an e-book manager. Prior to 9.12.0, calibre processes attacker-controlled composite_template metadata from a malicious EPUB, OPF, PDF, or similar file through program: and a nested template() call whose formatter does not inherit allow_python_templates=False, allowing a nested python: template to reach compile_python_template and execute arbitrary Python code when the file is opened or imported. This issue is fixed in version 9.12.0.

### References

- [https://github.com/kovidgoyal/calibre/security/advisories/GHSA-4f7g-rjfp-hmvx](https://github.com/kovidgoyal/calibre/security/advisories/GHSA-4f7g-rjfp-hmvx) (`x_refsource_CONFIRM`)
- [https://github.com/kovidgoyal/calibre/commit/dac9990458374a81a5372a768bba6527d965aac8](https://github.com/kovidgoyal/calibre/commit/dac9990458374a81a5372a768bba6527d965aac8) (`x_refsource_MISC`)
- [https://github.com/kovidgoyal/calibre/releases/tag/v9.12.0](https://github.com/kovidgoyal/calibre/releases/tag/v9.12.0) (`x_refsource_MISC`)

### Affected packages

- `calibre` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+calibre+in%3Atitle+-%3E+in%3Atitle))
  - 9.10.0@nixos-26.05
  - 9.10.0@nixos-unstable
- `pkgsRocm.calibre` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.calibre+in%3Atitle+-%3E+in%3Atitle))
  - 9.10.0@nixos-26.05
  - 9.10.0@nixos-unstable
Affected package maintainers: cc @sempiternal-aurora, @pSub

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552162
