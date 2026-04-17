From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?In_rsync_3.0.1_through_3.4.1,_receive=5Fxattr_relies_on_an_untr?= =?utf-8?q?usted_=E2=80=A6?=
Date: Fri, 17 Apr 2026 12:17:13 +0000
Message-ID: <510877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510877
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41035](https://nvd.nist.gov/vuln/detail/CVE-2026-41035)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1146)
- affected package maintainers: cc @balsoft, @pyrox0, @infinisil

## Description

In rsync 3.0.1 through 3.4.1, receive_xattr relies on an untrusted length value during a qsort call, leading to a receiver use-after-free. The victim must run rsync with -X (aka --xattrs). On Linux, many (but not all) common configurations are vulnerable. Non-Linux platforms are more widely vulnerable.

## References

- https://www.openwall.com/lists/oss-security/2026/04/16/2
- https://github.com/RsyncProject/rsync/issues/871
- http://www.openwall.com/lists/oss-security/2026/04/16/9

**7.4 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:L/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `rsync` (3.4.1@nixos-25.11, 3.4.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510877
