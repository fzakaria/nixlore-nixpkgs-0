From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdp: Authenticated RCE via unsanitized AlternateShell execution in xrdp-sesman
Date: Sun, 19 Apr 2026 15:24:41 +0000
Message-ID: <511426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511426
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33145](https://nvd.nist.gov/vuln/detail/CVE-2026-33145)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1157)
- affected package maintainers: cc @chvp, @lucasew

## Description

xrdp is an open source RDP server. Versions through 0.10.5 allow an authenticated remote user to execute arbitrary commands on the server due to unsafe handling of the AlternateShell parameter in xrdp-sesman. When the AllowAlternateShell setting is enabled (which is the default when not explicitly configured), xrdp accepts a client-supplied AlternateShell value and executes it via /bin/sh -c during session initialization. This results in shell-interpreted execution of unsanitized, user-controlled input. This behavior effectively provides a scriptable remote command execution primitive over RDP within the security context of the authenticated user, occurring prior to normal window manager startup. This can bypass expected session initialization flows and operational assumptions that restrict execution to interactive desktop environments. This issue has been fixed in version 0.10.6.

## References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-rmvv-7633-fg7h](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-rmvv-7633-fg7h) (`x_refsource_CONFIRM`)

**6.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `xrdp` (0.10.4.1@nixos-25.11, 0.10.4.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511426
