From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Buffer underflow in `H5Iget_name `/`H5G_get_name` if size is zero
Date: Tue, 21 Jul 2026 10:37:15 +0000
Message-ID: <544134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544134
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2187)

## [CVE-2026-26199](https://nvd.nist.gov/vuln/detail/CVE-2026-26199)

**5.9 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:A/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**Buffer underflow in `H5Iget_name `/`H5G_get_name` if size is zero**
HDF5 is a high-performance library and a file format specification that implements the HDF5 data model. If `H5Iget_name` is invoked on a group id with `0` for the size parameter, it will underflow when trying to place a null terminator in the buffer. This can occur if `H5Iget_name` is invoked in a way where `size` can be forced to zero, and there is important data before the `name` buffer.

### References

- [https://github.com/HDFGroup/hdf5/security/advisories/GHSA-5c6x-jmgf-f5vc](https://github.com/HDFGroup/hdf5/security/advisories/GHSA-5c6x-jmgf-f5vc) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/HDFGroup/hdf5/blob/develop/src/H5Gname.c#L474](https://github.com/HDFGroup/hdf5/blob/develop/src/H5Gname.c#L474) (`x_refsource_MISC`)

### Affected packages

- `hdf5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hdf5+in%3Atitle+-%3E+in%3Atitle))
  - 1.14.6@nixos-26.05
  - 1.14.6@nixos-unstable
- `hdf5-cpp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hdf5-cpp+in%3Atitle+-%3E+in%3Atitle))
  - 1.14.6@nixos-26.05
  - 1.14.6@nixos-unstable
- `hdf5-mpi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hdf5-mpi+in%3Atitle+-%3E+in%3Atitle))
  - 1.14.6@nixos-26.05
  - 1.14.6@nixos-unstable
- `hdf5_1_10` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+hdf5_1_10+in%3Atitle+-%3E+in%3Atitle))
  - 1.10.11@nixos-26.05
  - 1.10.11@nixos-unstable
Affected package maintainers: cc @markuskowa, @stephen-huan

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544134
