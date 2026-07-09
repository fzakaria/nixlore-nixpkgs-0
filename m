From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: seaweedfs: security issues < 4.34
Date: Thu, 09 Jul 2026 09:01:34 +0000
Message-ID: <539872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539872
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2101)

## [CVE-2026-55874](https://nvd.nist.gov/vuln/detail/CVE-2026-55874)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**SeaweedFS: Path traversal in the S3 gateway X-Amz-Copy-Source header allows cross-bucket object read**
SeaweedFS is a distributed storage system. Prior to 4.34, the S3 API gateway does not reject dot-dot path segments in the X-Amz-Copy-Source header used by CopyObject and UploadPartCopy, allowing an authenticated identity scoped to one bucket to read objects from other buckets through server-side copy. This issue is fixed in version 4.34.

### References

- [https://github.com/seaweedfs/seaweedfs/security/advisories/GHSA-56wq-x3wv-3ff4](https://github.com/seaweedfs/seaweedfs/security/advisories/GHSA-56wq-x3wv-3ff4) (`x_refsource_CONFIRM`)
- [https://github.com/seaweedfs/seaweedfs/pull/9929](https://github.com/seaweedfs/seaweedfs/pull/9929) (`x_refsource_MISC`)
- [https://github.com/seaweedfs/seaweedfs/commit/b44cf51fe931bd75aa4d37ae766bea90d7f85ccd](https://github.com/seaweedfs/seaweedfs/commit/b44cf51fe931bd75aa4d37ae766bea90d7f85ccd) (`x_refsource_MISC`)
- [https://github.com/seaweedfs/seaweedfs/releases/tag/4.34](https://github.com/seaweedfs/seaweedfs/releases/tag/4.34) (`x_refsource_MISC`)

### Affected packages

- `seaweedfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+seaweedfs+in%3Atitle+-%3E+in%3Atitle))
  - 4.19@nixos-26.05
  - 4.31@nixos-unstable
Affected package maintainers: cc @wozeparrot, @azahi, @cmacrae

## [CVE-2026-55873](https://nvd.nist.gov/vuln/detail/CVE-2026-55873)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**SeaweedFS: Improper authorization in the S3Tables / Iceberg REST management API lets a low-privileged S3 user enumerate administrator-owned table buckets**
SeaweedFS is a distributed storage system. In versions 4.08 through 4.33, requests signed with SigV4 service s3tables are routed to the S3Tables management API where authorization collapses account-less S3 identities into the shared admin account and fails open, allowing an authenticated low-privileged S3 user to enumerate administrator-owned table bucket names and ARNs. This issue is fixed in version 4.34.

### References

- [https://github.com/seaweedfs/seaweedfs/security/advisories/GHSA-hgpf-8634-g44c](https://github.com/seaweedfs/seaweedfs/security/advisories/GHSA-hgpf-8634-g44c) (`x_refsource_CONFIRM`)
- [https://github.com/seaweedfs/seaweedfs/pull/9961](https://github.com/seaweedfs/seaweedfs/pull/9961) (`x_refsource_MISC`)
- [https://github.com/seaweedfs/seaweedfs/commit/b13463880c1fa62e255c058a9228b63cc95b4b36](https://github.com/seaweedfs/seaweedfs/commit/b13463880c1fa62e255c058a9228b63cc95b4b36) (`x_refsource_MISC`)
- [https://github.com/seaweedfs/seaweedfs/releases/tag/4.34](https://github.com/seaweedfs/seaweedfs/releases/tag/4.34) (`x_refsource_MISC`)

### Affected packages

- `seaweedfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+seaweedfs+in%3Atitle+-%3E+in%3Atitle))
  - 4.19@nixos-26.05
  - 4.31@nixos-unstable
Affected package maintainers: cc @wozeparrot, @azahi, @cmacrae

## [CVE-2026-58372](https://nvd.nist.gov/vuln/detail/CVE-2026-58372)

**7.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**SeaweedFS < 4.34 - Cross-Bucket Object Deletion via DeleteObjects Request-Body Keys**
SeaweedFS before 4.34 contains a path traversal vulnerability in the S3 gateway DeleteMultipleObjectsHandler that allows authenticated S3 principals with write access to a single bucket to delete arbitrary objects in other tenants' buckets by supplying object keys containing ../ sequences in the DeleteObjects XML request body. Attackers can bypass authorization controls through a confused deputy condition, as the validateRequestPath middleware only inspects URL-captured path variables and never examines request-body keys, allowing the filer path to collapse directory traversal sequences and resolve deletions outside the authorized bucket.

### References

- [Release Notes](https://github.com/seaweedfs/seaweedfs/releases/tag/4.34) (`release-notes`)
- [Fix PR](https://github.com/seaweedfs/seaweedfs/pull/9931) (`issue-tracking`, `related`)
- [Fix Commit](https://github.com/seaweedfs/seaweedfs/commit/0345658ea8e7c6a3948ad190634b00866ec244c9) (`patch`)
- [Prior advisory (CVE-2026-54917) - incompletely fixed](https://github.com/seaweedfs/seaweedfs/security/advisories/GHSA-w62w-66v9-vvgv) (`exploit`)
- [Researcher Disclosure](https://github.com/geo-chen/oss/blob/main/seaweedfs.md) (`exploit`, `technical-description`)
- https://www.vulncheck.com/advisories/seaweedfs-cross-bucket-object-deletion-via-deleteobjects-request-body-keys (`third-party-advisory`)

### Affected packages

- `seaweedfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+seaweedfs+in%3Atitle+-%3E+in%3Atitle))
  - 4.19@nixos-26.05
  - 4.31@nixos-unstable
Affected package maintainers: cc @cmacrae, @wozeparrot, @azahi

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539872
