From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Samba: access control bypass via vfs_ceph_rgw case-insensitive open
Date: Thu, 29 Oct 2026 14:21:49 +0000
Message-ID: <580528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580528
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3211)

## [CVE-2026-109411](https://tracker.security.nixos.org/suggestions/by-id/62926) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-109411))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Samba: access control bypass via vfs_ceph_rgw case-insensitive open**
An access control bypass flaw was found in Samba's vfs_ceph_rgw module in it's openat() function. An authenticated user can bypass access controls to read or overwrite restricted files on shares configured with the experimental vfs_ceph_rgw module. When a client requests an existing file using mismatched character casing, the module fails to perform a case-insensitive lookup correctly, causing the server to treat the operation as creating a new file. As a result, the server skips standard permission checks on the existing file, allowing the attacker to access or overwrite sensitive data owned by other users.

### References

- https://access.redhat.com/security/cve/CVE-2026-109411 (`x_refsource_REDHAT`, `vdb-entry`)
- https://attachments.samba.org/attachment.cgi?id=19294
- https://attachments.samba.org/attachment.cgi?id=19295
- [RHBZ#2552136](https://bugzilla.redhat.com/show_bug.cgi?id=2552136) (`issue-tracking`, `x_refsource_REDHAT`)
- https://bugzilla.samba.org/show_bug.cgi?id=16276

## Affected packages

- `samba` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+samba+in%3Atitle+-%3E+in%3Atitle))
  - 4.23.10@master
  - 4.23.10@release-26.05
- `samba4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+samba4+in%3Atitle+-%3E+in%3Atitle))
  - 4.23.10@master
  - 4.23.10@release-26.05
- `sambaFull` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+sambaFull+in%3Atitle+-%3E+in%3Atitle))
  - 4.23.10@master
  - 4.23.10@release-26.05
- `samba4Full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+samba4Full+in%3Atitle+-%3E+in%3Atitle))
  - 4.23.10@master
  - 4.23.10@release-26.05

## Affected package maintainers

@aneeshusa

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580528
