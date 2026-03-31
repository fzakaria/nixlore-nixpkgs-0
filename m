From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtio-win: virtio-win: denial of service via unvalidated descriptor count in unmap request
Date: Tue, 31 Mar 2026 11:52:12 +0000
Message-ID: <505294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505294
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5164](https://nvd.nist.gov/vuln/detail/CVE-2026-5164)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0853)
- affected package maintainers: cc @anthonyroussel

## Description

A flaw was found in virtio-win. The `RhelDoUnMap()` function does not properly validate the number of descriptors provided by a user during an unmap request. A local user could exploit this input validation vulnerability by supplying an excessive number of descriptors, leading to a buffer overrun. This can cause a system crash, resulting in a Denial of Service (DoS).

**6.7 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `virtio-win` (0.1.285-1@nixos-25.11, 0.1.285-1@nixos-unstable)

## Additional comment
```
https://github.com/virtio-win/kvm-guest-drivers-windows/pull/1504
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505294
