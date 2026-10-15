From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Busybox: busybox: non-root mount option filter bypass allows clearing fstab security restrictions
Date: Thu, 15 Oct 2026 07:02:03 +0000
Message-ID: <574304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574304
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3035)

## [CVE-2026-88838](https://tracker.security.nixos.org/suggestions/by-id/54019) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-88838))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Busybox: busybox: non-root mount option filter bypass allows clearing fstab security restrictions**
A flaw was found in BusyBox's mount utility. A non-root user can bypass mount security restrictions set in /etc/fstab by specifying clearing-mask options on the command line. These options pass the non-root flag filter and are merged with fstab options as strings; when the combined options are re-parsed, clearing options can override nosuid, nodev, and noexec protections the administrator intended to enforce.

### References

- https://access.redhat.com/security/cve/CVE-2026-88838 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2531352](https://bugzilla.redhat.com/show_bug.cgi?id=2531352) (`issue-tracking`, `x_refsource_REDHAT`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/574304
