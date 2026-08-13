From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rubyPackages.loofah: security issues < 2.25.2
Date: Thu, 13 Aug 2026 07:25:04 +0000
Message-ID: <552158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552158
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2401)

## [CVE-2026-73491](https://nvd.nist.gov/vuln/detail/CVE-2026-73491)

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:N/PR:L/UI:N/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**Loofah `allowed_uri?` does not detect `javascript:` URIs split by named whitespace character references**
Loofah is a general library for manipulating and transforming HTML/XML documents and fragments, built on top of Nokogiri. From 2.25.0 until 2.25.2, Loofah::HTML5::Scrub.allowed_uri? does not reject javascript: URIs whose scheme is split or prefixed with the HTML5 named whitespace character references &Tab; or &NewLine;. CGI.unescapeHTML leaves those references intact, so allowed_uri? reports the URL safe even though a browser decodes and strips the tab or line feed and executes the resulting javascript: URL. This issue affects only callers that pass HTML-encoded strings directly to allowed_uri?; Loofah's default sanitize() path is not affected. This issue is fixed in version 2.25.2.

### References

- [https://github.com/flavorjones/loofah/security/advisories/GHSA-8whx-365g-h9vv](https://github.com/flavorjones/loofah/security/advisories/GHSA-8whx-365g-h9vv) (`x_refsource_CONFIRM`)
- [https://github.com/flavorjones/loofah/pull/308](https://github.com/flavorjones/loofah/pull/308) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/commit/5e91af861e3cdab47b91dd0b81f3afdfd13a5e19](https://github.com/flavorjones/loofah/commit/5e91af861e3cdab47b91dd0b81f3afdfd13a5e19) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/releases/tag/v2.25.2](https://github.com/flavorjones/loofah/releases/tag/v2.25.2) (`x_refsource_MISC`)

### Affected packages

- `rubyPackages.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable
- `rubyPackages_3_3.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable
- `rubyPackages_3_4.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable
- `rubyPackages_4_0.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable

## [CVE-2026-73490](https://nvd.nist.gov/vuln/detail/CVE-2026-73490)

**4.7 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Loofah: SVG `href` attribute bypasses local-reference restriction**
Loofah is a general library for manipulating and transforming HTML/XML documents and fragments, built on top of Nokogiri. Prior to 2.25.2, Loofah's HTML5 sanitizer applies its local-reference restriction only to the xlink:href attribute on SVG use and feImage elements, while browsers also accept the plain href attribute. A crafted sanitized SVG can therefore reference an arbitrary same-origin external document; use may render external SVG content containing scripts or other dangerous content, and feImage may load external images for tracking. Applications that sanitize user-supplied SVG with Loofah's default allowlist are affected. This issue is fixed in version 2.25.2.

### References

- [https://github.com/flavorjones/loofah/security/advisories/GHSA-9wjq-cp2p-hrgf](https://github.com/flavorjones/loofah/security/advisories/GHSA-9wjq-cp2p-hrgf) (`x_refsource_CONFIRM`)
- [https://github.com/flavorjones/loofah/pull/308](https://github.com/flavorjones/loofah/pull/308) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/commit/20867b9be689521887364b74822c41ef830523c9](https://github.com/flavorjones/loofah/commit/20867b9be689521887364b74822c41ef830523c9) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/releases/tag/v2.25.2](https://github.com/flavorjones/loofah/releases/tag/v2.25.2) (`x_refsource_MISC`)

### Affected packages

- `rubyPackages.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable
- `rubyPackages_3_3.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable
- `rubyPackages_3_4.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable
- `rubyPackages_4_0.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable

## [CVE-2026-73492](https://nvd.nist.gov/vuln/detail/CVE-2026-73492)

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:N/PR:L/UI:N/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**Loofah `allowed_uri?` does not detect `javascript:` URIs split by numeric character references without semicolons**
Loofah is a general library for manipulating and transforming HTML/XML documents and fragments, built on top of Nokogiri. From 2.25.0 until 2.25.2, Loofah::HTML5::Scrub.allowed_uri? does not reject javascript: or vbscript: URIs whose scheme is split by semicolon-less numeric character references such as &#58, &#9, &#10, or &#13. CGI.unescapeHTML leaves these references encoded, so allowed_uri? reports the URL safe even though a browser decodes an encoded colon or strips encoded whitespace and executes the resulting URI scheme. This issue affects only callers that pass HTML-encoded strings directly to allowed_uri?; Loofah's default sanitize() path is not affected. This issue is fixed in version 2.25.2.

### References

- [https://github.com/flavorjones/loofah/security/advisories/GHSA-5qhf-9phg-95m2](https://github.com/flavorjones/loofah/security/advisories/GHSA-5qhf-9phg-95m2) (`x_refsource_CONFIRM`)
- [https://github.com/flavorjones/loofah/pull/308](https://github.com/flavorjones/loofah/pull/308) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/commit/f1be9d893b5a8dd79240441a912d8897e74c38c0](https://github.com/flavorjones/loofah/commit/f1be9d893b5a8dd79240441a912d8897e74c38c0) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/releases/tag/v2.25.2](https://github.com/flavorjones/loofah/releases/tag/v2.25.2) (`x_refsource_MISC`)

### Affected packages

- `rubyPackages.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable
- `rubyPackages_3_3.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable
- `rubyPackages_3_4.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable
- `rubyPackages_4_0.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.loofah+in%3Atitle+-%3E+in%3Atitle))
  - 2.24.1@nixos-26.05
  - 2.24.1@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552158
