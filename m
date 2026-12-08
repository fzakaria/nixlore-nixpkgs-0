From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNU libcdio 0.93 through 2.4.0 NULL Pointer Dereference via udf_ff_traverse()
Date: Tue, 08 Dec 2026 13:57:03 +0000
Message-ID: <599267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599267
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3793)

## [CVE-2026-146825](https://tracker.security.nixos.org/suggestions/by-id/86866) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146825))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**GNU libcdio 0.93 through 2.4.0 NULL Pointer Dereference via udf_ff_traverse()**
GNU libcdio 0.93 through 2.4.0 contains a NULL pointer dereference vulnerability in udf_ff_traverse() that allows attackers to crash applications via malformed UDF filenames. Attackers can induce users to open a crafted UDF image with an invalid UCS-2BE File Identifier Descriptor filename, causing strcmp() on a NULL psz_name and denial of service.

### References

- https://github.com/libcdio/libcdio-C (`product`)
- https://github.com/libcdio/libcdio-C/pull/123 (`patch`, `issue-tracking`)
- https://github.com/libcdio/libcdio-C/blob/2.4.0/lib/udf/udf_fs.c#L240 (`technical-description`)
- https://github.com/libcdio/libcdio-C/commit/cfe052866b0b012126e716ef15a6c0e4d0510516 (`patch`)
- [VulnCheck Advisory: GNU libcdio 0.93 through 2.4.0 NULL Pointer Dereference via udf_ff_traverse()](https://www.vulncheck.com/advisories/gnu-libcdio-0.93-through-2.4.0-null-pointer-dereference-via-udf-ff-traverse) (`third-party-advisory`)

## Affected packages

- `libcdio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libcdio+in%3Atitle))
  - 2.4.0@master
  - 2.3.0@release-26.05
  - 2.4.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599267
