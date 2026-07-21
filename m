From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pyasn1: security issues < 0.6.4
Date: Tue, 21 Jul 2026 11:12:40 +0000
Message-ID: <544150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544150
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2197)

## [CVE-2026-59886](https://nvd.nist.gov/vuln/detail/CVE-2026-59886)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**pyasn1: Uncontrolled resource consumption when converting decoded REAL values**
pyasn1 is a generic ASN.1 library for Python. Prior to 0.6.4, the univ.Real type converted its mantissa, base, and exponent value to a Python float using exact big-integer exponentiation. A BER, CER, or DER encoded REAL value only a few bytes long can carry a very large exponent, causing float conversion through prettyPrint(), str(), comparison, arithmetic, int(), or an explicit float() call to consume excessive CPU and memory and hang applications that decode untrusted ASN.1 data and then print, log, or compare decoded objects. This issue is fixed in version 0.6.4.

### References

- [https://github.com/pyasn1/pyasn1/security/advisories/GHSA-hm4w-wwcw-mr6r](https://github.com/pyasn1/pyasn1/security/advisories/GHSA-hm4w-wwcw-mr6r) (`x_refsource_CONFIRM`)
- [https://github.com/pyasn1/pyasn1/commit/e60c691cb91addb8fcefa2f537e85ede6fb1e886](https://github.com/pyasn1/pyasn1/commit/e60c691cb91addb8fcefa2f537e85ede6fb1e886) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/releases/tag/v0.6.4](https://github.com/pyasn1/pyasn1/releases/tag/v0.6.4) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.pyasn1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.pyasn1+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.3@nixos-26.05
  - 0.6.3@nixos-unstable
- `python314Packages.pyasn1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.pyasn1+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.3@nixos-26.05
  - 0.6.3@nixos-unstable

### Additional comment
```
Needs a backport
```
## [CVE-2026-59885](https://nvd.nist.gov/vuln/detail/CVE-2026-59885)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**pyasn1: Quadratic complexity in OBJECT IDENTIFIER and RELATIVE-OID processing allows denial of service**
pyasn1 is a generic ASN.1 library for Python. Prior to 0.6.4, the BER, CER, and DER decoders process OBJECT IDENTIFIER and RELATIVE-OID values in quadratic time relative to the number of arcs, so a small crafted payload containing an OID with many arcs consumes excessive CPU per decode() call and can deny service to applications that decode untrusted ASN.1 data. The corresponding encoders have the same quadratic behavior when an application re-encodes previously decoded attacker-supplied values. This issue is fixed in version 0.6.4.

### References

- [https://github.com/pyasn1/pyasn1/security/advisories/GHSA-8ppf-4f7h-5ppj](https://github.com/pyasn1/pyasn1/security/advisories/GHSA-8ppf-4f7h-5ppj) (`x_refsource_CONFIRM`)
- [https://github.com/pyasn1/pyasn1/commit/45bdb19eb7df4b3780fe9c912c63e99bffc39dd9](https://github.com/pyasn1/pyasn1/commit/45bdb19eb7df4b3780fe9c912c63e99bffc39dd9) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/releases/tag/v0.6.4](https://github.com/pyasn1/pyasn1/releases/tag/v0.6.4) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.pyasn1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.pyasn1+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.3@nixos-26.05
  - 0.6.3@nixos-unstable
- `python314Packages.pyasn1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.pyasn1+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.3@nixos-26.05
  - 0.6.3@nixos-unstable

### Additional comment
```
Needs a backport
```
## [CVE-2026-59884](https://nvd.nist.gov/vuln/detail/CVE-2026-59884)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**pyasn1 BER/CER/DER decoder denial of service via unbounded long-form tag IDs**
pyasn1 is a generic ASN.1 library for Python. Prior to 0.6.4, the BER decoder shared by the CER and DER codecs parses long-form tags by accumulating continuation octets without an upper bound on the tag ID size, allowing a crafted input to force construction of an arbitrarily large integer with CPU cost growing quadratically and to trigger unhandled ValueError exceptions in Python 3.11+ error formatting paths. Any application decoding untrusted BER, CER, or DER input is affected. This issue is fixed in version 0.6.4.

### References

- [https://github.com/pyasn1/pyasn1/security/advisories/GHSA-m4p7-r5rc-7g4j](https://github.com/pyasn1/pyasn1/security/advisories/GHSA-m4p7-r5rc-7g4j) (`x_refsource_CONFIRM`)
- [https://github.com/pyasn1/pyasn1/commit/628e36ecbb5277a3f01572ce418ef54271b165a5](https://github.com/pyasn1/pyasn1/commit/628e36ecbb5277a3f01572ce418ef54271b165a5) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/releases/tag/v0.6.4](https://github.com/pyasn1/pyasn1/releases/tag/v0.6.4) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.pyasn1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.pyasn1+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.3@nixos-26.05
  - 0.6.3@nixos-unstable
- `python314Packages.pyasn1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.pyasn1+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.3@nixos-26.05
  - 0.6.3@nixos-unstable

### Additional comment
```
Needs a backport
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544150
