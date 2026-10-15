From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Busybox: busybox: udhcpc integer underflow in dhcp packet length calculation causes denial of service
Date: Thu, 15 Oct 2026 07:01:35 +0000
Message-ID: <574300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574300
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3031)

## [CVE-2026-88833](https://tracker.security.nixos.org/suggestions/by-id/53597) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-88833))

**6.5 MEDIUM** | CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Busybox: busybox: udhcpc integer underflow in dhcp packet length calculation causes denial of service**
A flaw was found in BusyBox's udhcpc DHCP client. When processing raw DHCP packets, the client replaces the validated packet length with an attacker-controlled value from the IP header without re-validating the minimum size. This leads to an integer underflow when subtracting header sizes, causing a subsequent memory copy with a massively oversized length. An attacker on the same network segment can send a specially crafted packet to crash the DHCP client, resulting in denial of service and loss of network connectivity.

### References

- https://access.redhat.com/security/cve/CVE-2026-88833 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2531347](https://bugzilla.redhat.com/show_bug.cgi?id=2531347) (`issue-tracking`, `x_refsource_REDHAT`)

## Affected packages

- `busybox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+busybox+in%3Atitle+-%3E+in%3Atitle))
  - 1.37.0@master
  - 1.36.1@release-25.05
  - 1.36.1@release-25.11
  - 1.37.0@release-26.05
- `busybox-sandbox-shell` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+busybox-sandbox-shell+in%3Atitle+-%3E+in%3Atitle))
  - 1.37.0@master
  - 1.36.1@release-25.05
  - 1.36.1@release-25.11
  - 1.37.0@release-26.05

## Affected package maintainers

@TethysSvensson, @andir, @alyssais, @pyrox0, @balsoft

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574300
