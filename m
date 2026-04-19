From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdp: Pre-authentication out-of-bounds reads in channel parsers
Date: Sun, 19 Apr 2026 15:25:29 +0000
Message-ID: <511444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511444
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33689](https://nvd.nist.gov/vuln/detail/CVE-2026-33689)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1175)
- affected package maintainers: cc @chvp, @lucasew

## Description

xrdp is an open source RDP server. Versions through 0.10.5 have an out-of-bounds read vulnerability in the pre-authentication RDP message parsing logic. A remote, unauthenticated attacker can trigger this flaw by sending a specially crafted sequence of packets during the initial connection phase. This vulnerability results from insufficient validation of input buffer lengths before processing dynamic channel communication. Successful exploitation can lead to a denial-of-service (DoS) condition via a process crash or potential disclosure of sensitive information from the service's memory space. This issue has been fixed in version 0.10.6.

## References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-92mr-6wpp-27jj](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-92mr-6wpp-27jj) (`x_refsource_CONFIRM`)

Affected packages
- `xrdp` (0.10.4.1@nixos-25.11, 0.10.4.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511444
