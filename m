From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rpm-ostree: rpm-ostree: incorrect authorization check for local file override package installs
Date: Tue, 08 Dec 2026 16:04:14 +0000
Message-ID: <599449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599449
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3917)

## [CVE-2026-145539](https://tracker.security.nixos.org/suggestions/by-id/86388) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145539))

**4.4 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Rpm-ostree: rpm-ostree: incorrect authorization check for local file override package installs**
A vulnerability was found in rpm-ostree where the component checks an incorrect internal name when determining which authorization is required to install locally supplied packages in file-override mode. As a result, the dedicated authorization for installing locally supplied packages is never requested for them. On systems where custom polkit rules grant repository-based package installation while withholding locally supplied package installation, a user holding only the weaker grant can supply an RPM file of their choosing and have it imported and applied to the next system deployment without the additional authorization that should be required. In shipped configurations the weaker grant is limited to administrator accounts, so the issue can only be exploited by an administrator there; exploitation by a non-administrative user requires a modified polkit rule granting the weaker action to such an account. Default configurations are not affected because all of the relevant operations require the same administrator authorization.

### References

- [RHBZ#2584159](https://bugzilla.redhat.com/show_bug.cgi?id=2584159) (`issue-tracking`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-145539 (`x_refsource_REDHAT`, `vdb-entry`)

## Affected packages

- `rpm-ostree` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rpm-ostree+in%3Atitle))
  - 2026.1@master
  - 2026.1@release-26.05
  - 2026.1@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599449
