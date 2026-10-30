From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: botan3: security issues < 3.13.0 (backport needed)
Date: Fri, 30 Oct 2026 08:34:24 +0000
Message-ID: <580838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580838
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3227)

## [CVE-2026-118766](https://tracker.security.nixos.org/suggestions/by-id/63690) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118766))

**6.1 MEDIUM** | CVSS:3.1/AV:A/AC:L/PR:N/UI:N/S:C/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Botan: Online OCSP redirects enable blind requests to internal HTTP services**
Botan is a C++ cryptography library. Prior to 3.13.0, Botan's online OCSP client allowed a single HTTP redirect while posting an OCSP request to the URI in a certificate's Authority Information Access extension. A malicious OCSP responder or an on-path attacker could redirect the client to make one blind request to an otherwise unreachable internal HTTP service. The primary impact is blind SSRF that might affect internal services with non-idempotent GET handlers, and response timing can provide a coarse internal-service oracle. This issue is fixed in version 3.13.0.

### References

- [https://github.com/randombit/botan/security/advisories/GHSA-9qgq-q9j4-4f82](https://github.com/randombit/botan/security/advisories/GHSA-9qgq-q9j4-4f82) (`x_refsource_CONFIRM`)
- [https://github.com/randombit/botan/pull/5815](https://github.com/randombit/botan/pull/5815) (`x_refsource_MISC`)
- [https://github.com/randombit/botan/commit/9791ca39a556c76186b1fc943c7d8d460712d58f](https://github.com/randombit/botan/commit/9791ca39a556c76186b1fc943c7d8d460712d58f) (`x_refsource_MISC`)

### Additional comment
```
Needs a backport
```
## [CVE-2026-118767](https://tracker.security.nixos.org/suggestions/by-id/63794) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118767))

**4.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Botan: Python binding bcrypt APIs truncate passwords containing embedded NULs**
Botan is a C++ cryptography library. From 1.11.22 until 3.13.0, Botan's Python binding converted Python strings containing U+0000 to const char* values without consistently rejecting the embedded NUL, causing bcrypt and check_bcrypt to process only the prefix before the NUL. Applications could validate a longer password but hash a shorter effective value, allowing application password-policy bypass; scrypt and argon2 are unaffected. This issue is fixed in version 3.13.0.

### References

- [https://github.com/randombit/botan/security/advisories/GHSA-w8gj-5xrm-gvrp](https://github.com/randombit/botan/security/advisories/GHSA-w8gj-5xrm-gvrp) (`x_refsource_CONFIRM`)
- [https://github.com/randombit/botan/pull/5814](https://github.com/randombit/botan/pull/5814) (`x_refsource_MISC`)
- [https://github.com/randombit/botan/commit/5a4ac737e72e18a08eca848049e3dd38571c73b4](https://github.com/randombit/botan/commit/5a4ac737e72e18a08eca848049e3dd38571c73b4) (`x_refsource_MISC`)

## [CVE-2026-118769](https://tracker.security.nixos.org/suggestions/by-id/63866) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118769))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Botan: Integer overflow when reporting block size in FFI can cause memory corruption**
Botan is a C++ cryptography library. From 2.1.0 until 3.13.0, the Botan C API function botan_block_cipher_block_size converted a size_t block size to int without a bounds check. In an application that accepts external algorithm parameter strings and uses the FFI raw ECB mode, an attacker can select the variable-block-size Lion cipher so that the reported size is truncated, the caller allocates insufficient memory, and later block processing causes memory corruption. The C++ API and normally used C API modes such as CBC and CTR are unaffected. This issue is fixed in version 3.13.0.

### References

- [https://github.com/randombit/botan/security/advisories/GHSA-c68p-822g-jfvr](https://github.com/randombit/botan/security/advisories/GHSA-c68p-822g-jfvr) (`x_refsource_CONFIRM`)
- [https://github.com/randombit/botan/pull/5805](https://github.com/randombit/botan/pull/5805) (`x_refsource_MISC`)
- [https://github.com/randombit/botan/commit/c6089ab7fab616517d56c447c93e13a5c57a0af3](https://github.com/randombit/botan/commit/c6089ab7fab616517d56c447c93e13a5c57a0af3) (`x_refsource_MISC`)

### Additional comment
```
Needs a backport
```
## [CVE-2026-118768](https://tracker.security.nixos.org/suggestions/by-id/63598) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118768))

**5.9 MEDIUM** | CVSS:4.0/AV:A/AC:L/AT:P/PR:N/UI:P/VC:N/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**Botan: CLI utility `ocsp_check` accepts unauthenticated responses**
Botan is a C++ cryptography library. From 1.11.34 until 3.13.0, the botan ocsp_check command requested an OCSP response from a certificate's Authority Information Access URL without verifying the response signature or authorizing the signer. A malicious responder or on-path attacker could return a matching and timely GOOD response with an empty, invalid, or unauthorized signature, causing a revoked certificate to produce exit status 0 and OCSP check OK output. Only the command-line interface is affected. This issue is fixed in version 3.13.0.

### References

- [https://github.com/randombit/botan/security/advisories/GHSA-mpr7-9494-4qcw](https://github.com/randombit/botan/security/advisories/GHSA-mpr7-9494-4qcw) (`x_refsource_CONFIRM`)
- [https://github.com/randombit/botan/pull/5825](https://github.com/randombit/botan/pull/5825) (`x_refsource_MISC`)
- [https://github.com/randombit/botan/commit/46b2a9ca59b0797184fbf7537495bda6e61a1983](https://github.com/randombit/botan/commit/46b2a9ca59b0797184fbf7537495bda6e61a1983) (`x_refsource_MISC`)

## Affected packages

- `botan3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+botan3+in%3Atitle+-%3E+in%3Atitle))
  - 3.13.0@master
  - 3.12.0@release-26.05
- `botanEsdm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+botanEsdm+in%3Atitle+-%3E+in%3Atitle))
  - 3.13.0@master
  - 3.12.0@release-26.05
- `python313Packages.botan3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.botan3+in%3Atitle+-%3E+in%3Atitle))
  - 3.13.0@master
  - 3.12.0@release-26.05
- `python314Packages.botan3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.botan3+in%3Atitle+-%3E+in%3Atitle))
  - 3.13.0@master
  - 3.12.0@release-26.05

## Affected package maintainers

@7c6f434c, @nikstur, @thillux

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580838
