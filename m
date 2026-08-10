From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Policycoreutils: policycoreutils: toctou race condition in fixfiles allows arbitrary selinux label manipulation
Date: Mon, 10 Aug 2026 12:24:38 +0000
Message-ID: <551117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551117
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2376)

## [CVE-2026-19079](https://nvd.nist.gov/vuln/detail/CVE-2026-19079)

**4.4 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Policycoreutils: policycoreutils: toctou race condition in fixfiles allows arbitrary selinux label manipulation**
A TOCTOU (Time-of-Check-Time-of-Use) race condition vulnerability was found in the fixfiles script in policycoreutils. When running fixfiles relabel or fixfiles restore, the script used find and chcon commands to locate and relabel unlabeled files under /tmp and other directories. A local attacker could exploit a race window between the file discovery and the label change operation by swapping directory components with symlinks, causing chcon to follow the symlink and modify SELinux labels on arbitrary system files. This could undermine SELinux mandatory access control protections on critical files such as /etc/shadow.

### References

- [RHSA-2026:51861](https://access.redhat.com/errata/RHSA-2026:51861) (`x_refsource_REDHAT`, `vendor-advisory`)
- https://access.redhat.com/security/cve/CVE-2026-19079 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2511976](https://bugzilla.redhat.com/show_bug.cgi?id=2511976) (`x_refsource_REDHAT`, `issue-tracking`)
- https://github.com/SELinuxProject/selinux/commit/a556538c2d5d2583273e025b45c02651fef47679

### Affected packages

- `policycoreutils` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+policycoreutils+in%3Atitle+-%3E+in%3Atitle))
  - 3.10@nixos-26.05
  - 3.10@nixos-unstable
- `selinuxPackages.policycoreutils` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+selinuxPackages.policycoreutils+in%3Atitle+-%3E+in%3Atitle))
  - 3.10@nixos-26.05
  - 3.10@nixos-unstable
Affected package maintainers: cc @RossComputerGuy, @numinit

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551117
