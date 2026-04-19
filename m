From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdp: Pre-authentication out-of-bounds reads in RDP capability and channel parsers
Date: Sun, 19 Apr 2026 15:25:39 +0000
Message-ID: <511446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511446
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33516](https://nvd.nist.gov/vuln/detail/CVE-2026-33516)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1177)
- affected package maintainers: cc @chvp, @lucasew

## Description

xrdp is an open source RDP server. Versions through 0.10.5 contain an out-of-bounds read vulnerability during the RDP capability exchange phase. The issue occurs when memory is accessed before validating the remaining buffer length. A remote, unauthenticated attacker can trigger this vulnerability by sending a specially crafted Confirm Active PDU. Successful exploitation could lead to a denial of service (process crash) or potential disclosure of sensitive information from the process memory. This issue has been fixed in version 0.10.6.

## References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-rvh9-9wm3-28c7](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-rvh9-9wm3-28c7) (`x_refsource_CONFIRM`)

Affected packages
- `xrdp` (0.10.4.1@nixos-25.11, 0.10.4.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511446
