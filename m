From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: seaweedfs: security issues < 4.46
Date: Fri, 27 Nov 2026 13:53:53 +0000
Message-ID: <594124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594124
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3661)

## [CVE-2026-133464](https://tracker.security.nixos.org/suggestions/by-id/79122) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133464))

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

**SeaweedFS: SFTP accepts an empty password for any user account configured without a password (public-key-only users)**
SeaweedFS is a distributed storage system for files and blobs. Prior to version 4.46, FileStore.ValidatePassword in the SFTP server does not reject zero-length secrets before comparing them, causing an empty login password to match any account configured without one, such as public-key-only or certificate-only users. Because password authentication is enabled by default, a remote attacker who knows a valid username can log in without a key or secret and obtain an SFTP session with that user's home directory and path permissions. This issue is fixed in version 4.46.

### References

- [https://github.com/seaweedfs/seaweedfs/security/advisories/GHSA-q9rj-8p2j-whg4](https://github.com/seaweedfs/seaweedfs/security/advisories/GHSA-q9rj-8p2j-whg4) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/seaweedfs/seaweedfs/commit/3cdfe648eb14e20fa5383b52076b38af94dbbc8c](https://github.com/seaweedfs/seaweedfs/commit/3cdfe648eb14e20fa5383b52076b38af94dbbc8c) (`x_refsource_MISC`)

## [CVE-2026-133463](https://tracker.security.nixos.org/suggestions/by-id/79343) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133463))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**SeaweedFS S3 API: Bucket policy not enforced on POST Object uploads — an S3 identity can overwrite another identity's data**
SeaweedFS is a distributed storage system for files and blobs. Prior to version 4.46, the S3 gateway does not evaluate bucket policies on POST Object uploads, which are multipart/form-data POST requests to the bucket. An authenticated S3 identity that a bucket policy restricts, such as to a key prefix or by source IP, can create or overwrite objects it is denied by sending the upload as a POST instead of a PUT. This issue has been fixed in version 4.46.

### References

- [https://github.com/seaweedfs/seaweedfs/security/advisories/GHSA-qmx6-fpcw-q3xg](https://github.com/seaweedfs/seaweedfs/security/advisories/GHSA-qmx6-fpcw-q3xg) (`x_refsource_CONFIRM`)
- [https://github.com/seaweedfs/seaweedfs/commit/77a9dd4b9ec31d2e9e3bde91f1e8d695b107d29a](https://github.com/seaweedfs/seaweedfs/commit/77a9dd4b9ec31d2e9e3bde91f1e8d695b107d29a) (`x_refsource_MISC`)
- [https://github.com/seaweedfs/seaweedfs/releases/tag/4.46](https://github.com/seaweedfs/seaweedfs/releases/tag/4.46) (`x_refsource_MISC`)

## Affected packages

- `seaweedfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+seaweedfs+in%3Atitle))
  - 4.55@master
  - 4.36@release-26.05
  - 4.55@release-26.11

## Affected package maintainers

@cmacrae, @wozeparrot, @azahi

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594124
