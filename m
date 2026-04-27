From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxml: Default configuration of iterparse() and ETCompatXMLParser() allows XXE to local files
Date: Mon, 27 Apr 2026 08:37:17 +0000
Message-ID: <513925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513925
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41066](https://nvd.nist.gov/vuln/detail/CVE-2026-41066)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1271)

## Description

lxml is a library for processing XML and HTML in the Python language. Prior to 6.1.0, using either of the two parsers in the default configuration (with resolve_entities=True) allows untrusted XML input to read local files. Setting the resolve_entities option explicitly to resolve_entities='internal' or resolve_entities=False disables the local file access. This vulnerability is fixed in 6.1.0.

## References

- [https://github.com/lxml/lxml/security/advisories/GHSA-vfmq-68hx-4jfw](https://github.com/lxml/lxml/security/advisories/GHSA-vfmq-68hx-4jfw) (`x_refsource_CONFIRM`)
- [https://bugs.launchpad.net/lxml/+bug/2146291](https://bugs.launchpad.net/lxml/+bug/2146291) (`x_refsource_MISC`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `python312Packages.lxml` (6.0.2@nixos-25.11)
- `python313Packages.lxml` (6.0.2@nixos-25.11, 6.0.2@nixos-unstable)
- `python314Packages.lxml` (6.0.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513925
