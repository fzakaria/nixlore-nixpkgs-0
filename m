From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Github.com/containers/crun: crun: container image can bypass the read-only rootfs remount via a volume over /proc/1
Date: Tue, 08 Dec 2026 15:57:25 +0000
Message-ID: <599414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599414
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3891)

## [CVE-2026-115520](https://tracker.security.nixos.org/suggestions/by-id/85618) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115520))

**7.9 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Github.com/containers/crun: crun: container image can bypass the read-only rootfs remount via a volume over /proc/1**
A flaw was found in crun. This vulnerability allows an attacker to achieve privilege escalation by supplying a malicious container image. During container checkpoint and restore operations, crun fails to properly sanitize mount destination paths when registering them with CRIU (Checkpoint/Restore In Userspace). By placing specific delimiter characters within a symbolic link inside the container filesystem, an attacker can manipulate mount definitions and force crun to mount arbitrary host directories into the restored container with read-write access.

### References

- [RHBZ#2559208](https://bugzilla.redhat.com/show_bug.cgi?id=2559208) (`x_refsource_REDHAT`, `issue-tracking`)
- https://github.com/containers/crun/releases/tag/1.31
- https://access.redhat.com/security/cve/CVE-2026-115520 (`vdb-entry`, `x_refsource_REDHAT`)
- https://github.com/containers/crun/security/advisories/GHSA-2mxx-58qc-p466
- https://github.com/opencontainers/runc/security/advisories/GHSA-g2c3-j8g3-7gpw
- https://github.com/checkpoint-restore/criu/security/advisories/GHSA-7ww7-53q2-wrwx

## Affected packages

- `crun` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+crun+in%3Atitle))
  - 1.31@master
  - 1.27.1@release-26.05
  - 1.31@release-26.11

## Affected package maintainers

@saschagrunert, @vdemeester

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599414
