From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Corosync: corosync: denial of service and information disclosure via crafted udp packet
Date: Thu, 02 Apr 2026 06:41:09 +0000
Message-ID: <505920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505920
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35091](https://nvd.nist.gov/vuln/detail/CVE-2026-35091)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0942)
- affected package maintainers: cc @ryantm, @montag451

## Description

A flaw was found in Corosync. A remote unauthenticated attacker can exploit a wrong return value vulnerability in the Corosync membership commit token sanity check by sending a specially crafted User Datagram Protocol (UDP) packet. This can lead to an out-of-bounds read, causing a denial of service (DoS) and potentially disclosing limited memory contents. This vulnerability affects Corosync when running in totemudp/totemudpu mode, which is the default configuration.

## References

- https://access.redhat.com/security/cve/CVE-2026-35091 (`x_refsource_REDHAT`, `vdb-entry`)
- https://bugzilla.redhat.com/show_bug.cgi?id=2453169
- [RHBZ#2453813](https://bugzilla.redhat.com/show_bug.cgi?id=2453813) (`issue-tracking`, `x_refsource_REDHAT`)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `corosync` (3.1.9@nixos-25.11, 3.1.9@nixos-unstable)

## Additional comment
```
No upstream fix (2026-04-02)

RH tracking issue: https://bugzilla.redhat.com/show_bug.cgi?id=2453169
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505920
