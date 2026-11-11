From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nokogiri : Possible SSRF on JRuby when resolving external DTDs or entities with `NONET` set
Date: Wed, 11 Nov 2026 13:14:56 +0000
Message-ID: <586716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586716
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3442)

## [CVE-2026-126062](https://tracker.security.nixos.org/suggestions/by-id/70656) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-126062))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Nokogiri : Possible SSRF on JRuby when resolving external DTDs or entities with `NONET` set**
Nokogiri is an open source XML and HTML library for the Ruby programming language. Prior to 1.19.5, on JRuby, applications that parse untrusted XML with DTDLOAD, DTDVALID, or NOENT can have the NONET restriction bypassed when an external DTD or entity uses a short-form IPv4 host or uses absolute paths resolved against a network URL. The resolver can treat these identifiers as local and send a network request, potentially enabling server-side request forgery. CRuby and default parse options are not affected. This issue is fixed in version 1.19.5.

### References

- [https://github.com/sparklemotion/nokogiri/security/advisories/GHSA-v995-44v6-5fqm](https://github.com/sparklemotion/nokogiri/security/advisories/GHSA-v995-44v6-5fqm) (`x_refsource_CONFIRM`)
- [https://github.com/sparklemotion/nokogiri/pull/3752](https://github.com/sparklemotion/nokogiri/pull/3752) (`x_refsource_MISC`)
- [https://github.com/sparklemotion/nokogiri/commit/97f41b65f4ee0cac859b87f0b26d2648c4806cb8](https://github.com/sparklemotion/nokogiri/commit/97f41b65f4ee0cac859b87f0b26d2648c4806cb8) (`x_refsource_MISC`)
- [https://github.com/sparklemotion/nokogiri/commit/e448ca2827a9198644610fb730259e12baacdeac](https://github.com/sparklemotion/nokogiri/commit/e448ca2827a9198644610fb730259e12baacdeac) (`x_refsource_MISC`)
- [https://github.com/sparklemotion/nokogiri/releases/tag/v1.19.5](https://github.com/sparklemotion/nokogiri/releases/tag/v1.19.5) (`x_refsource_MISC`)

## Affected packages

- `rubyPackages.nokogiri` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.nokogiri+in%3Atitle))
  - 1.19.4@master
  - 1.19.4@release-26.05
- `rubyPackages_3_3.nokogiri` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.nokogiri+in%3Atitle))
  - 1.19.4@release-26.05
- `rubyPackages_3_4.nokogiri` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.nokogiri+in%3Atitle))
  - 1.19.4@master
  - 1.19.4@release-26.05
- `rubyPackages_4_0.nokogiri` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.nokogiri+in%3Atitle))
  - 1.19.4@master
  - 1.19.4@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586716
