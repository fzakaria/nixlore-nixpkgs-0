From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pyasn1: security issues < 0.6.5
Date: Fri, 30 Oct 2026 08:32:00 +0000
Message-ID: <580836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580836
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3225)

## [CVE-2026-119194](https://tracker.security.nixos.org/suggestions/by-id/63870) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119194))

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

**pyasn1: Quadratic CPU use in schemaless BER/CER/DER container decoding**
pyasn1 is a generic ASN.1 library for Python. From 0.3.3 until 0.6.5, schemaless container decoding stores every decoded component's TagSet in a growing set even though only one-versus-multiple tag types must be distinguished. Attacker-controlled BER, CER, or DER input contains many distinct long tag IDs whose TagSet hashes collide. Each later set insertion compares against an increasing number of earlier colliding tags in ConstructedPayloadDecoderBase._decodeComponentsSchemaless, producing quadratic CPU work while decoded values and order remain valid. Repeated inputs can exhaust decoder CPU and reduce service availability. This issue is fixed in version 0.6.5.

### References

- [https://github.com/pyasn1/pyasn1/security/advisories/GHSA-fm9c-5rcf-2q5p](https://github.com/pyasn1/pyasn1/security/advisories/GHSA-fm9c-5rcf-2q5p) (`x_refsource_CONFIRM`)
- [https://github.com/pyasn1/pyasn1/pull/132](https://github.com/pyasn1/pyasn1/pull/132) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/commit/a36e3a3d067148d26197a6b7221fd0e2cde9cc86](https://github.com/pyasn1/pyasn1/commit/a36e3a3d067148d26197a6b7221fd0e2cde9cc86) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/releases/tag/v0.6.5](https://github.com/pyasn1/pyasn1/releases/tag/v0.6.5) (`x_refsource_MISC`)

## [CVE-2026-119196](https://tracker.security.nixos.org/suggestions/by-id/63494) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119196))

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

**pyasn1: Quadratic CPU consumption in constructed BIT STRING decoding**
pyasn1 is a generic ASN.1 library for Python. Prior to 0.6.5, constructed BIT STRING decoding repeatedly shifts and copies the complete bit value accumulated from earlier fragments. Attacker-controlled BER or CER input contains many constructed BIT STRING fragments; schema-driven DER also accepts a definite-length constructed BIT STRING. BitStringPayloadDecoder repeatedly calls BitString.fromOctetString with the prior bitString as prepend, shifting an ever-growing SizedInteger for each fragment and causing quadratic work. Large fragmented values can exhaust CPU during decode() without requiring later conversion or formatting. This issue is fixed in version 0.6.5.

### References

- [https://github.com/pyasn1/pyasn1/security/advisories/GHSA-2qm8-x737-gmw5](https://github.com/pyasn1/pyasn1/security/advisories/GHSA-2qm8-x737-gmw5) (`x_refsource_CONFIRM`)
- [https://github.com/pyasn1/pyasn1/pull/132](https://github.com/pyasn1/pyasn1/pull/132) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/commit/73ba7b043cc7e92cb37f16f2c955bff93b0e6f6c](https://github.com/pyasn1/pyasn1/commit/73ba7b043cc7e92cb37f16f2c955bff93b0e6f6c) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/releases/tag/v0.6.5](https://github.com/pyasn1/pyasn1/releases/tag/v0.6.5) (`x_refsource_MISC`)

## [CVE-2026-119195](https://tracker.security.nixos.org/suggestions/by-id/63692) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119195))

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

**pyasn1: Quadratic-time denial of service in constructed string and indefinite-length ANY decoding**
pyasn1 is a generic ASN.1 library for Python. Prior to 0.6.5, constructed string and indefinite-length ANY decoding repeatedly concatenates each fragment onto a growing bytes value. Attacker-controlled BER or CER data can use many constructed OCTET STRING or character-string fragments. DER rejects constructed OCTET STRING without a schema, but accepts its definite-length form when asn1Spec selects univ.OctetString; it also accepts constructed character strings such as UTF8String without a schema, even though those encodings are not valid DER. The separate indefinite-length ANY path is reachable in BER and CER when asn1Spec selects univ.Any; DER rejects indefinite lengths. OctetStringPayloadDecoder uses growing header concatenation and AnyPayloadDecoder.indefLenValueDecoder uses growing chunk concatenation, repeatedly copying an increasing prefix and causing quadratic work. A sufficiently fragmented value can occupy decoding workers and cause CPU exhaustion without confidentiality or integrity impact. This issue is fixed in version 0.6.5.

### References

- [https://github.com/pyasn1/pyasn1/security/advisories/GHSA-9m75-vc3g-4x39](https://github.com/pyasn1/pyasn1/security/advisories/GHSA-9m75-vc3g-4x39) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/pyasn1/pyasn1/pull/132](https://github.com/pyasn1/pyasn1/pull/132) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/commit/4ce00797c594b59c1fd6b86d9ebc3ba87b7ec9f9](https://github.com/pyasn1/pyasn1/commit/4ce00797c594b59c1fd6b86d9ebc3ba87b7ec9f9) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/releases/tag/v0.6.5](https://github.com/pyasn1/pyasn1/releases/tag/v0.6.5) (`x_refsource_MISC`)

## [CVE-2026-119197](https://tracker.security.nixos.org/suggestions/by-id/63884) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119197))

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

**pyasn1: Quadratic-complexity denial of service in binary REAL decoding**
pyasn1 is a generic ASN.1 library for Python. Prior to 0.6.5, binary REAL decoding builds a large mantissa one octet at a time by shifting a growing integer and slicing the remaining byte string. Attacker-controlled ASN.1 includes a binary-encoded REAL with a large mantissa and reaches BER, CER, or DER decode(), with or without a schema containing REAL. RealPayloadDecoder.valueDecoder repeatedly performs a left shift, OR, and suffix copy for every mantissa octet, making decode time quadratic in mantissa length. A comparatively small REAL value can hold a decoding worker on one CPU core for seconds or longer and cause availability loss. This issue is fixed in version 0.6.5.

### References

- [https://github.com/pyasn1/pyasn1/security/advisories/GHSA-mm57-4v3p-rchx](https://github.com/pyasn1/pyasn1/security/advisories/GHSA-mm57-4v3p-rchx) (`x_refsource_CONFIRM`)
- [https://github.com/pyasn1/pyasn1/pull/132](https://github.com/pyasn1/pyasn1/pull/132) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/commit/ce3ec3390784780a530047e0e77be5ff457636a4](https://github.com/pyasn1/pyasn1/commit/ce3ec3390784780a530047e0e77be5ff457636a4) (`x_refsource_MISC`)
- [https://github.com/pyasn1/pyasn1/releases/tag/v0.6.5](https://github.com/pyasn1/pyasn1/releases/tag/v0.6.5) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.pyasn1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.pyasn1+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.4@master
  - 0.6.3@release-26.05
- `python314Packages.pyasn1` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.pyasn1+in%3Atitle+-%3E+in%3Atitle))
  - 0.6.4@master
  - 0.6.3@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580836
