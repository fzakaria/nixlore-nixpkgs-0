From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetBird: Local Privilege Escalation via Unauthenticated IPC Socket
Date: Fri, 27 Nov 2026 13:49:34 +0000
Message-ID: <594115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594115
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3652)

## [CVE-2026-115576](https://tracker.security.nixos.org/suggestions/by-id/80153) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115576))

**8.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**NetBird: Local Privilege Escalation via Unauthenticated IPC Socket**
NetBird is a zero-trust networking platform that connects people, machines, and AI agents across any network. From versions 0.5.0 through 0.75.1, the client daemon exposes its gRPC control interface to any local process without authentication. On Linux, macOS, and FreeBSD, the interface is a Unix domain socket that is accessible to all local users, allowing any of them to control the daemon. An attacker with a low-privilege account can read or modify privileged VPN and daemon settings, disconnect or hijack the NetBird peer, and gain an unauthenticated root shell via the built-in SSH server. This issue is fixed in version 0.76.0.

### References

- [https://github.com/netbirdio/netbird/security/advisories/GHSA-qcpp-8vwj-hhwr](https://github.com/netbirdio/netbird/security/advisories/GHSA-qcpp-8vwj-hhwr) (`x_refsource_CONFIRM`)
- [https://github.com/netbirdio/netbird/pull/6967](https://github.com/netbirdio/netbird/pull/6967) (`x_refsource_MISC`)
- [https://github.com/netbirdio/netbird/commit/0f5d2d91fb3d969e30cb13396e5b6917a8f6617b](https://github.com/netbirdio/netbird/commit/0f5d2d91fb3d969e30cb13396e5b6917a8f6617b) (`x_refsource_MISC`)
- [https://github.com/netbirdio/netbird/releases/tag/v0.76.0](https://github.com/netbirdio/netbird/releases/tag/v0.76.0) (`x_refsource_MISC`)

### Additional comment
```
Needs something for 26.05
```
## Affected packages

- `netbird` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netbird+in%3Atitle))
  - 0.82.0@master
  - 0.71.4@release-26.05
  - 0.82.0@release-26.11

## Affected package maintainers

@LoCrealloc, @Saturn745

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594115
