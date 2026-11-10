From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XRootD: Path traversal in directory listing allows access to the parent directory via trailing ".." pattern
Date: Tue, 10 Nov 2026 14:19:22 +0000
Message-ID: <586132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586132
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3434)

## [CVE-2026-125113](https://tracker.security.nixos.org/suggestions/by-id/68860) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-125113))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**XRootD: Path traversal in directory listing allows access to the parent directory via trailing ".." pattern**
The XRootD project provides a high-performance, fault-tolerant, and secure solution for handling large amounts of data distributed across multiple storage resources. Prior to version 5.9.2, XRootD's rpCheck() function in src/XrdXrootd/XrdXrootdXeq.cc rejects a parent-directory component only when two dots are followed by a slash and does not reject a terminal two-dot component. An unauthenticated attacker can append /.. to an exported path in xrdfs ls or an HTTP PROPFIND request, bypass the all.export directory scope, and cause directory and filename enumeration in the parent directory under oss.localroot. The demonstrated vector does not permit file download or disclose file contents. This issue is fixed in version 5.9.2.

### References

- [https://github.com/xrootd/xrootd/security/advisories/GHSA-vj8v-p5vw-m6v5](https://github.com/xrootd/xrootd/security/advisories/GHSA-vj8v-p5vw-m6v5) (`x_refsource_CONFIRM`)
- [https://github.com/xrootd/xrootd/commit/0b96a52e2439aecb74f3b3eef7e782bbfaf4a64a](https://github.com/xrootd/xrootd/commit/0b96a52e2439aecb74f3b3eef7e782bbfaf4a64a) (`x_refsource_MISC`)
- [https://github.com/xrootd/xrootd/releases/tag/v5.9.2](https://github.com/xrootd/xrootd/releases/tag/v5.9.2) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `xrootd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrootd+in%3Atitle))
  - 6.0.2@master
  - 5.9.1@release-26.05
- `python313Packages.xrootd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.xrootd+in%3Atitle))
  - 6.0.2@master
  - 5.9.1@release-26.05
- `python314Packages.xrootd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.xrootd+in%3Atitle))
  - 6.0.2@master
  - 5.9.1@release-26.05

## Affected package maintainers

@GaetanLepage, @ShamrockLee

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586132
