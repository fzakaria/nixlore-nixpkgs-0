From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Util-linux: util-linux: access control bypass due to improper hostname canonicalization
Date: Sun, 05 Apr 2026 19:10:02 +0000
Message-ID: <507036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507036
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-3184](https://nvd.nist.gov/vuln/detail/CVE-2026-3184)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0952)
- affected package maintainers: cc @numinit

## Description

A flaw was found in util-linux. Improper hostname canonicalization in the `login(1)` utility, when invoked with the `-h` option, can modify the supplied remote hostname before setting `PAM_RHOST`. A remote attacker could exploit this by providing a specially crafted hostname, potentially bypassing host-based Pluggable Authentication Modules (PAM) access control rules that rely on fully qualified domain names. This could lead to unauthorized access.

## References

- [RHBZ#2442570](https://bugzilla.redhat.com/show_bug.cgi?id=2442570) (`issue-tracking`, `x_refsource_REDHAT`)

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `utillinux` (2.41.3@nixos-25.11, 2.41.3@nixos-unstable)
- `util-linux` (2.41.3@nixos-25.11, 2.41.3@nixos-unstable)

## Additional comment
```
Patch: https://github.com/util-linux/util-linux/commit/8b29aeb081e297e48c4c1ac53d88ae07e1331984
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507036
