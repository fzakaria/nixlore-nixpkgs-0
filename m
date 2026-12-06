From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Freeipa: ipa: freeipa: anonymous vlv proxy aci and delegated cn=config add permission allow unauthenticated ldap client to assume the admin identity
Date: Sun, 06 Dec 2026 03:05:30 +0000
Message-ID: <598179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598179
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3779)

## [CVE-2026-102498](https://tracker.security.nixos.org/suggestions/by-id/84185) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102498))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Freeipa: ipa: freeipa: anonymous vlv proxy aci and delegated cn=config add permission allow unauthenticated ldap client to assume the admin identity**
A flaw was found in FreeIPA. The VLV feature entry's ACI grants the proxy right to unauthenticated clients. An unauthenticated LDAP client can exploit this, combined with how the directory server evaluates proxied authorization, to be authorized as the built-in administrator for operations within the ACI's scope, and to add configuration entries there via a separately delegated permission. This allows a remote, unauthenticated attacker to obtain administrator-equivalent write access under cn=config, which can be further escalated to full FreeIPA administrator compromise once the planted configuration is loaded on the next server restart.

### References

- [RHSA-2026:105881](https://access.redhat.com/errata/RHSA-2026:105881) (`vendor-advisory`, `x_refsource_REDHAT`)
- [RHSA-2026:105882](https://access.redhat.com/errata/RHSA-2026:105882) (`vendor-advisory`, `x_refsource_REDHAT`)
- [RHBZ#2541356](https://bugzilla.redhat.com/show_bug.cgi?id=2541356) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-102498 (`x_refsource_REDHAT`, `vdb-entry`)

### Additional comment
```
https://www.freeipa.org/release-notes/4-13-7.html
```
## Affected packages

- `freeipa` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freeipa+in%3Atitle))
  - 4.13.7@master
  - 4.12.5@release-26.05
  - 4.13.7@release-26.11

## Affected package maintainers

@benley, @s1341

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598179
