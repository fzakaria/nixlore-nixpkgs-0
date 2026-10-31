From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tesseract: security issues < 5.5.4
Date: Sat, 31 Oct 2026 10:57:33 +0000
Message-ID: <581348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581348
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3268)

## [CVE-2026-119341](https://tracker.security.nixos.org/suggestions/by-id/64223) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119341))

**0.0 NONE** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Tesseract: File-controlled pointers still reach `delete` in ADAPT_CLASS_STRUCT destructor**
Tesseract is an open source OCR engine. Prior to 5.5.4, ReadAdaptedClass in src/classify/adaptive.cpp raw-reads an ADAPT_CLASS_STRUCT from a pre-adapted-template .a file without neutralizing TempProtos and Config pointer fields before any destructor path. When the legacy engine is selected, classify_use_pre_adapted_templates is enabled, and an attacker can write the output-basename .a file, the success or rejection path can pass file-controlled pointers to ~ADAPT_CLASS_STRUCT and operator delete, causing memory corruption and denial of service. This issue is fixed in version 5.5.4.

### References

- [https://github.com/tesseract-ocr/tesseract/security/advisories/GHSA-357f-833m-3f83](https://github.com/tesseract-ocr/tesseract/security/advisories/GHSA-357f-833m-3f83) (`x_refsource_CONFIRM`)
- [https://github.com/tesseract-ocr/tesseract/pull/4645](https://github.com/tesseract-ocr/tesseract/pull/4645) (`x_refsource_MISC`)
- [https://github.com/tesseract-ocr/tesseract/commit/614e971036d2b95d521057ff63d68d6612429b23](https://github.com/tesseract-ocr/tesseract/commit/614e971036d2b95d521057ff63d68d6612429b23) (`x_refsource_MISC`)
- [https://github.com/tesseract-ocr/tesseract/releases/tag/5.5.4](https://github.com/tesseract-ocr/tesseract/releases/tag/5.5.4) (`x_refsource_MISC`)

## [CVE-2026-119339](https://tracker.security.nixos.org/suggestions/by-id/64596) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119339))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Tesseract: Crafted LSTM model (`WeightMatrix` mode byte) triggers `ASSERT_HOST` abort in `WeightMatrix::DeSerializeOld` under `FAST_FLOAT` — Denial of Service**
Tesseract is an open source OCR engine. Prior to 5.5.4, WeightMatrix::DeSerialize trusts a mode byte from a traineddata LSTM network and calls WeightMatrix::DeSerializeOld when kDoubleFlag is clear. In default FAST_FLOAT builds, DeSerializeOld invokes ASSERT_HOST instead of returning an error, so loading a crafted model through TessBaseAPI::Init terminates the process and causes denial of service. This issue is fixed in version 5.5.4.

### References

- [https://github.com/tesseract-ocr/tesseract/security/advisories/GHSA-h9g4-frjx-6cj3](https://github.com/tesseract-ocr/tesseract/security/advisories/GHSA-h9g4-frjx-6cj3) (`x_refsource_CONFIRM`)
- [https://github.com/tesseract-ocr/tesseract/pull/4657](https://github.com/tesseract-ocr/tesseract/pull/4657) (`x_refsource_MISC`)
- [https://github.com/tesseract-ocr/tesseract/commit/c053424327352b9d5180aa7540c1f9e67c64f27e](https://github.com/tesseract-ocr/tesseract/commit/c053424327352b9d5180aa7540c1f9e67c64f27e) (`x_refsource_MISC`)
- [https://github.com/tesseract-ocr/tesseract/releases/tag/5.5.4](https://github.com/tesseract-ocr/tesseract/releases/tag/5.5.4) (`x_refsource_MISC`)

## [CVE-2026-119340](https://tracker.security.nixos.org/suggestions/by-id/64418) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119340))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Tesseract: GENERIC_2D_ARRAY DeSerializeSize signed integer comparison bypass allows negative dimensions**
Tesseract is an open source OCR engine. Prior to 5.5.4, GENERIC_2D_ARRAY::DeSerializeSize in src/ccstruct/matrix.h reads matrix dimensions as signed int32_t values and compares them only with UINT16_MAX, allowing negative values to reach ResizeNoInit. Negative dimensions or a 65535 by 65535 product can create inconsistent allocation state and later out-of-bounds accesses while loading a crafted traineddata file, causing denial of service. This issue is fixed in version 5.5.4.

### References

- [https://github.com/tesseract-ocr/tesseract/security/advisories/GHSA-6xhq-wvww-6xfg](https://github.com/tesseract-ocr/tesseract/security/advisories/GHSA-6xhq-wvww-6xfg) (`x_refsource_CONFIRM`)
- [https://github.com/tesseract-ocr/tesseract/pull/4649](https://github.com/tesseract-ocr/tesseract/pull/4649) (`x_refsource_MISC`)
- [https://github.com/tesseract-ocr/tesseract/commit/048e92378f1a34dcdaf94bc515c7552ac01f08ef](https://github.com/tesseract-ocr/tesseract/commit/048e92378f1a34dcdaf94bc515c7552ac01f08ef) (`x_refsource_MISC`)
- [https://github.com/tesseract-ocr/tesseract/releases/tag/5.5.4](https://github.com/tesseract-ocr/tesseract/releases/tag/5.5.4) (`x_refsource_MISC`)

## Affected packages

- `tesseract` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tesseract+in%3Atitle+-%3E+in%3Atitle))
  - 5.5.3@master
  - 5.5.3@release-26.05
- `tesseract5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tesseract5+in%3Atitle+-%3E+in%3Atitle))
  - 5.5.3@master
  - 5.5.3@release-26.05

## Affected package maintainers

@PatrickDaG

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581348
