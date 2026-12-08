From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Github.com/containers/crun: crun: malicious image can bind-mount an arbitrary host directory into a container across checkpoint/restore
Date: Tue, 08 Dec 2026 14:19:59 +0000
Message-ID: <599350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599350
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3863)

## [CVE-2026-115521](https://tracker.security.nixos.org/suggestions/by-id/85335) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115521))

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

**Github.com/containers/crun: crun: malicious image can bind-mount an arbitrary host directory into a container across checkpoint/restore**
A flaw was found in crun. When configuring container storage, crun's fallback remount mechanism can resolve paths inside the container's environment after changing the root directory. A malicious container image or volume configuration can redirect read-only remount operations away from the container's root filesystem. Consequently, the root filesystem remains writable instead of read-only, allowing container workloads to modify files intended to be protected.

### References

- [RHBZ#2559209](https://bugzilla.redhat.com/show_bug.cgi?id=2559209) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/containers/crun/releases/tag/1.31
- https://access.redhat.com/security/cve/CVE-2026-115521 (`x_refsource_REDHAT`, `vdb-entry`)
- https://github.com/containers/crun/security/advisories/GHSA-jj7h-4c3m-j6wf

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599350
