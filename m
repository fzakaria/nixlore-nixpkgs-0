From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rubyPackages.loofah: security issues < 2.25.3
Date: Sat, 14 Nov 2026 12:14:02 +0000
Message-ID: <588108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588108
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3460)

## [CVE-2026-126205](https://tracker.security.nixos.org/suggestions/by-id/71688) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-126205))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Loofah: Regular expression denial of service in the SVG local-reference check**
Loofah is a general library for manipulating and transforming HTML/XML documents and fragments, built on top of Nokogiri. Prior to 2.25.3, the Loofah HTML5 sanitizer checks href and xlink:href on elements in SVG_ALLOW_LOCAL_HREF with a regular expression whose line anchor and newline-matching whitespace cause an all-whitespace value to be rescanned from every line start. An attacker can submit an SVG reference element with a long multiline-whitespace attribute and consume CPU quadratically during sanitization. CRuby 3.1 and earlier and JRuby are affected, while CRuby 3.2 and later uses linear-time regular-expression matching. The default safelist reaches the vulnerable check without a configuration change. This issue is fixed in version 2.25.3.

### References

- [https://github.com/flavorjones/loofah/security/advisories/GHSA-mf2j-8f84-cc9q](https://github.com/flavorjones/loofah/security/advisories/GHSA-mf2j-8f84-cc9q) (`x_refsource_CONFIRM`)
- [https://github.com/flavorjones/loofah/pull/324](https://github.com/flavorjones/loofah/pull/324) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/commit/2f31e7fae36036c9882d3d0fae720e1014c57cd1](https://github.com/flavorjones/loofah/commit/2f31e7fae36036c9882d3d0fae720e1014c57cd1) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/releases/tag/v2.25.3](https://github.com/flavorjones/loofah/releases/tag/v2.25.3) (`x_refsource_MISC`)

## [CVE-2026-126206](https://tracker.security.nixos.org/suggestions/by-id/71949) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-126206))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**Loofah allowed_uri? treats data:text&sol;html as safe text/plain**
Loofah is a general library for manipulating and transforming HTML/XML documents and fragments, built on top of Nokogiri. In 2.25.2, Loofah::HTML5::Scrub.allowed_uri? treats a data URI mediatype containing the HTML5 named solidus reference &sol; as malformed and falls back to the allowed text/plain, while a browser decodes the reference and interprets the same value as text/html. An application that validates a user-controlled URL with this helper and renders the approved value in href or another browser-interpreted URI attribute can allow cross-site scripting. Rails::HTML::Sanitizer.allowed_uri? re-exports the affected helper. Loofah's default sanitize() path is not affected because Nokogiri decodes the entity before URI validation. This issue is fixed in version 2.25.3.

### References

- [https://github.com/flavorjones/loofah/security/advisories/GHSA-jcff-cj73-4w4f](https://github.com/flavorjones/loofah/security/advisories/GHSA-jcff-cj73-4w4f) (`x_refsource_CONFIRM`)
- [https://github.com/flavorjones/loofah/pull/324](https://github.com/flavorjones/loofah/pull/324) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/commit/ad92002966053309f83b550861e2ef04bc714744](https://github.com/flavorjones/loofah/commit/ad92002966053309f83b550861e2ef04bc714744) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/releases/tag/v2.25.3](https://github.com/flavorjones/loofah/releases/tag/v2.25.3) (`x_refsource_MISC`)

## [CVE-2026-126207](https://tracker.security.nixos.org/suggestions/by-id/71684) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-126207))

**4.7 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Loofah: CSS url() sanitization bypass via escaped parentheses**
Loofah is a general library for manipulating and transforming HTML/XML documents and fragments, built on top of Nokogiri. Prior to 2.25.3, Loofah::HTML5::Scrub.scrub_css checks only the first parse of a style attribute, then rebuilds CSS with identifier escapes decoded so escaped parentheses, property names, comments, or quotes can become a live url() without a second safety check. An attacker can use list-style to make a viewer's browser request an attacker-chosen URL when content renders, or cursor to make the request on hover. The request can disclose the viewer's IP address, user agent, access timing, and access to internal-network hosts, but no script survives sanitization and the attacker cannot read the response. This issue is fixed in version 2.25.3.

### References

- [https://github.com/flavorjones/loofah/security/advisories/GHSA-m3x9-938q-5767](https://github.com/flavorjones/loofah/security/advisories/GHSA-m3x9-938q-5767) (`x_refsource_CONFIRM`)
- [https://github.com/flavorjones/loofah/pull/324](https://github.com/flavorjones/loofah/pull/324) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/commit/b198a36e44c9c5408163ac50787825e8ca0b166b](https://github.com/flavorjones/loofah/commit/b198a36e44c9c5408163ac50787825e8ca0b166b) (`x_refsource_MISC`)
- [https://github.com/flavorjones/loofah/releases/tag/v2.25.3](https://github.com/flavorjones/loofah/releases/tag/v2.25.3) (`x_refsource_MISC`)

## Affected packages

- `rubyPackages.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.loofah+in%3Atitle))
  - 2.25.2@master
  - 2.25.2@release-26.05
- `rubyPackages_3_3.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.loofah+in%3Atitle))
  - 2.25.2@release-26.05
- `rubyPackages_3_4.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.loofah+in%3Atitle))
  - 2.25.2@master
  - 2.25.2@release-26.05
- `rubyPackages_4_0.loofah` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.loofah+in%3Atitle))
  - 2.25.2@master
  - 2.25.2@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588108
