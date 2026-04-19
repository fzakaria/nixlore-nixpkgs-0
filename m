From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firebird server hangs when using specific clumplet on batch creation
Date: Sun, 19 Apr 2026 15:24:58 +0000
Message-ID: <511434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511434
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28214](https://nvd.nist.gov/vuln/detail/CVE-2026-28214)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1165)
- affected package maintainers: cc @MarcWeber, @bbenno

## Description

Firebird is an open-source relational database management system. In versions prior to 5.0.4, 4.0.7 and 3.0.14, the ClumpletReader::getClumpletSize() function can overflow the totalLength value when parsing a Wide type clumplet, causing an infinite loop. An authenticated user with INSERT privileges on any table can exploit this via a crafted Batch Parameter Block to cause a denial of service against the server. This issue has been fixed in versions 5.0.4, 4.0.7 and 3.0.14.

## References

- [https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-7cq5-994r-jhrf](https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-7cq5-994r-jhrf) (`x_refsource_CONFIRM`)

Affected packages
- `firebird` (4.0.6@nixos-25.11, 4.0.6@nixos-unstable)
- `firebird_3` (3.0.13@nixos-25.11, 3.0.13@nixos-unstable)
- `firebird_4` (4.0.6@nixos-25.11, 4.0.6@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511434
