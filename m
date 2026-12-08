From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remark42 through 1.18.0 Path Traversal via Comment Image IDs
Date: Tue, 08 Dec 2026 16:04:18 +0000
Message-ID: <599450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599450
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3918)

## [CVE-2026-145819](https://tracker.security.nixos.org/suggestions/by-id/86414) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145819))

**5.9 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:P/VC:L/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**Remark42 through 1.18.0 Path Traversal via Comment Image IDs**
Remark42 through 1.18.0 contains a path traversal vulnerability that allows authenticated commenters to touch, probe, and delete files by embedding '..' segments in comment img src paths. Attackers can post a comment with an image URL ending in /../<filename> so that admin deletion removes files such as the bolt database, causing data loss and denial of service.

### References

- https://github.com/umputun/remark42/pull/2277 (`issue-tracking`, `patch`)
- https://github.com/umputun/remark42/commit/0e1ad2ad6cb6acb7e92057c1ef44af7485bea47a (`patch`)
- https://github.com/umputun/remark42/blob/v1.18.0/backend/app/store/image/image.go#L241-L256 (`technical-description`)
- https://github.com/umputun/remark42/blob/v1.18.0/backend/app/store/image/fs_store.go#L193-L216 (`technical-description`)
- [VulnCheck Advisory: Remark42 through 1.18.0 Path Traversal via Comment Image IDs](https://www.vulncheck.com/advisories/remark42-through-1.18.0-path-traversal-via-comment-image-ids) (`third-party-advisory`)

## Affected packages

- `remark42` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+remark42+in%3Atitle))
  - 1.18.0@master
  - 1.16.4@release-26.05
  - 1.18.0@release-26.11

## Affected package maintainers

@janhencic

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599450
