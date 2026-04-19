From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdp: Heap buffer overflow in xrdp_sec_process_logon_info() via incorrect g_strncat length calculation
Date: Sun, 19 Apr 2026 15:25:32 +0000
Message-ID: <511445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511445
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32624](https://nvd.nist.gov/vuln/detail/CVE-2026-32624)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1176)
- affected package maintainers: cc @chvp, @lucasew

## Description

xrdp is an open source RDP server. Versions through 0.10.5 contain a heap-based buffer overflow vulnerability in its logon processing. In environments where domain_user_separator is configured in xrdp.ini, an unauthenticated remote attacker can send a crafted, excessively long username and domain name to overflow the internal buffer. This can corrupt adjacent memory regions, potentially leading to a Denial of Service (DoS) or unexpected behavior. The domain_name_separator directive is commented out by default, systems are not affected by this vulnerability unless it is intentionally configured. This issue has been fixed in version 0.10.6.

## References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-7q2g-6fjr-h6pp](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-7q2g-6fjr-h6pp) (`x_refsource_CONFIRM`)

Affected packages
- `xrdp` (0.10.4.1@nixos-25.11, 0.10.4.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511445
