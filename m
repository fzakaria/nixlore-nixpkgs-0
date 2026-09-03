From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: util-linux: security issues < 2.42.3
Date: Thu, 03 Sep 2026 11:42:52 +0000
Message-ID: <559501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559501
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2485)

## [CVE-2026-78409](https://nvd.nist.gov/vuln/detail/CVE-2026-78409)

**7.0 HIGH** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Util-linux: util-linux: x-mount.subdir detached-tree resolution can escape via intermediate symlinks**
The X-mount.subdir option uses a detached-tree fast path on Linux 6.15 and later and passes the configured subdirectory to open_tree() with AT_SYMLINK_NOFOLLOW. That flag does not stop intermediate symlink traversal or keep resolution inside the newly mounted filesystem. A local unprivileged user with an fstab-authorized X-mount.subdir entry can attach a host path at the intended mountpoint.

### References

- https://access.redhat.com/security/cve/CVE-2026-78409 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2522607](https://bugzilla.redhat.com/show_bug.cgi?id=2522607) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/util-linux/util-linux/security/advisories/GHSA-8f2p-47x3-43mv (`exploit`)

### Affected packages

- `util-linux` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+util-linux+in%3Atitle+-%3E+in%3Atitle))
  - 2.42@nixos-26.05
  - 2.42@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @andir, @balsoft

## [CVE-2026-78410](https://nvd.nist.gov/vuln/detail/CVE-2026-78410)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Util-linux: util-linux: restricted bind mounts do not pin the source, allowing x-mount.owner/group/mode redirection**
A flaw was found in util-linux. Restricted bind mounts take the source path from fstab but do not pin that source before the privileged mount. A local unprivileged user who can replace the authorized source or a writable ancestor can redirect SUID mount(8) to bind another host directory. If the fstab entry also sets X-mount.owner, X-mount.group, or X-mount.mode, root then changes ownership or mode on that redirected inode.

### References

- https://access.redhat.com/security/cve/CVE-2026-78410 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2522684](https://bugzilla.redhat.com/show_bug.cgi?id=2522684) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/util-linux/util-linux/security/advisories/GHSA-rh77-686x-2f2m

### Affected packages

- `util-linux` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+util-linux+in%3Atitle+-%3E+in%3Atitle))
  - 2.42@nixos-26.05
  - 2.42@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @andir, @balsoft

## [CVE-2026-78408](https://nvd.nist.gov/vuln/detail/CVE-2026-78408)

**7.9 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:C/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Util-linux: util-linux: nsenter --join-cgroup leaks root cgroup migration authority**
The nsenter --join-cgroup option opens the target cgroup.procs file as root and leaves that file descriptor open across later namespace and credential changes and across execve(). Because the kernel checks later cgroup migrations using the credentials from the original open, a program run in an attacker-controlled target can inherit root's ability to move host processes between cgroups. After a privileged operator uses --join-cgroup against that target, an unprivileged user can migrate and terminate unrelated root processes.

### References

- https://access.redhat.com/security/cve/CVE-2026-78408 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2522497](https://bugzilla.redhat.com/show_bug.cgi?id=2522497) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/util-linux/util-linux/security/advisories/GHSA-55fx-f4gg-cfhj

### Affected packages

- `util-linux` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+util-linux+in%3Atitle+-%3E+in%3Atitle))
  - 2.42@nixos-26.05
  - 2.42@nixos-unstable
Affected package maintainers: cc @numinit, @pyrox0, @andir, @balsoft

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559501
