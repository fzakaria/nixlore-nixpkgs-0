From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XML::LibXML versions through 2.0210 for Perl read out-of-bounds heap memory when parsing XML node names containing truncated UTF-8 byte sequences
Date: Mon, 11 May 2026 17:46:35 +0000
Message-ID: <519088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519088
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-8177](https://nvd.nist.gov/vuln/detail/CVE-2026-8177)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1473)

## Description

XML::LibXML versions through 2.0210 for Perl read out-of-bounds heap memory when parsing XML node names containing truncated UTF-8 byte sequences.

A node name ending in the middle of a multi byte UTF-8 sequence causes the parser to read past the end of the input string into adjacent heap memory.

Any Perl process that passes attacker controlled strings to XML::LibXML's DOM node-name methods can reach this path on the default API. The likely consequence is a crash, causing denial of service.

## References

- https://github.com/cpan-authors/XML-LibXML/issues/146 (`issue-tracking`)
- https://github.com/cpan-authors/XML-LibXML/pull/149 (`issue-tracking`)
- https://github.com/cpan-authors/XML-LibXML/commit/15652bd905a6c9dda59a81b14d4766adbbae2ea8.patch (`patch`)

Affected packages
- `perlPackages.XMLLibXML` (2.0210@nixos-25.11, 2.0210@nixos-unstable)
- `perl5Packages.XMLLibXML` (2.0210@nixos-unstable)
- `perl538Packages.XMLLibXML` (2.0210@nixos-25.11)
- `perl540Packages.XMLLibXML` (2.0210@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519088
