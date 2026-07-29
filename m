From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goshs: security issues < 2.1.4 (backport needed)
Date: Wed, 29 Jul 2026 07:33:19 +0000
Message-ID: <547000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547000
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2305)

## [CVE-2026-54719](https://nvd.nist.gov/vuln/detail/CVE-2026-54719)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**goshs: File-based .goshs ACL authorization bypass via the ?bulk zip-download route (unauthenticated read; residual of CVE-2026-40189)**
goshs is a feature-rich single-binary file server for red teamers and developers. Prior to 2.1.1, the httpserver/updown.go bulkDownload handler for ?bulk&file= ZIP downloads did not call findEffectiveACL or applyCustomAuth, allowing unauthenticated reads of files protected only by .goshs folder ACLs and block lists. This issue is fixed in version 2.1.1. This vulnerability exists due to an incomplete fix for CVE-2026-40189.

### References

- [https://github.com/goshs-labs/goshs/security/advisories/GHSA-rmxw-pq4x-3fvh](https://github.com/goshs-labs/goshs/security/advisories/GHSA-rmxw-pq4x-3fvh) (`x_refsource_CONFIRM`)
- [https://github.com/goshs-labs/goshs/commit/7cf911a26ace737e1a55b7dc073e307a25f7fd1d](https://github.com/goshs-labs/goshs/commit/7cf911a26ace737e1a55b7dc073e307a25f7fd1d) (`x_refsource_MISC`)
- [https://github.com/goshs-labs/goshs/releases/tag/v2.1.1](https://github.com/goshs-labs/goshs/releases/tag/v2.1.1) (`x_refsource_MISC`)

### Affected packages

- `goshs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+goshs+in%3Atitle+-%3E+in%3Atitle))
  - 2.0.8@nixos-26.05
  - 2.1.3@nixos-unstable
Affected package maintainers: cc @matthiasbeyer, @SEIAROTg, @fabaff

### Additional comment
```
26.05 needs some backports
```
## [CVE-2026-64863](https://nvd.nist.gov/vuln/detail/CVE-2026-64863)

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**goshs --no-delete WebDAV MOVE bypass allows file deletion/overwrite**
goshs is a feature-rich single-binary file server for red teamers and developers. Prior to 2.1.4, the httpserver/server.go wdGuard handled WebDAV MOVE as a write-only method and did not enforce --no-delete, allowing WebDAV clients to delete or overwrite files via MOVE with Overwrite: T. This issue is fixed in version 2.1.4.

### References

- [https://github.com/goshs-labs/goshs/security/advisories/GHSA-hq33-8jgp-8qq3](https://github.com/goshs-labs/goshs/security/advisories/GHSA-hq33-8jgp-8qq3) (`x_refsource_CONFIRM`)
- [https://github.com/goshs-labs/goshs/commit/0444ac6b1a8176ddae70d940adf7a26b2e5a6c29](https://github.com/goshs-labs/goshs/commit/0444ac6b1a8176ddae70d940adf7a26b2e5a6c29) (`x_refsource_MISC`)
- [https://github.com/goshs-labs/goshs/releases/tag/v2.1.4](https://github.com/goshs-labs/goshs/releases/tag/v2.1.4) (`x_refsource_MISC`)

### Affected packages

- `goshs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+goshs+in%3Atitle+-%3E+in%3Atitle))
  - 2.0.8@nixos-26.05
  - 2.1.3@nixos-unstable
Affected package maintainers: cc @matthiasbeyer, @SEIAROTg, @fabaff

## [CVE-2026-62325](https://nvd.nist.gov/vuln/detail/CVE-2026-62325)

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**goshs SFTP authentication bypass via empty password (incomplete fix of CVE-2026-40884)**
goshs is a feature-rich single-binary file server for red teamers and developers. From 2.1.3 until 2.1.4, the sftpserver/sftpserver.go password handler used Username != "" && Password != "", so running goshs with -b 'admin:' -sftp and no -fkf left both SFTP authentication handlers unset and allowed unauthenticated file access. This issue is fixed in version 2.1.4.

### References

- [https://github.com/goshs-labs/goshs/security/advisories/GHSA-rjrw-mjq6-hpmm](https://github.com/goshs-labs/goshs/security/advisories/GHSA-rjrw-mjq6-hpmm) (`x_refsource_CONFIRM`)
- [https://github.com/goshs-labs/goshs/commit/32f4a0e1790a709f722d0f3b2341f139d003180a](https://github.com/goshs-labs/goshs/commit/32f4a0e1790a709f722d0f3b2341f139d003180a) (`x_refsource_MISC`)
- [https://github.com/goshs-labs/goshs/releases/tag/v2.1.4](https://github.com/goshs-labs/goshs/releases/tag/v2.1.4) (`x_refsource_MISC`)

### Affected packages

- `goshs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+goshs+in%3Atitle+-%3E+in%3Atitle))
  - 2.0.8@nixos-26.05
  - 2.1.3@nixos-unstable
Affected package maintainers: cc @matthiasbeyer, @SEIAROTg, @fabaff

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547000
