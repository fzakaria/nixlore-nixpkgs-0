From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups: security issues < 2.4.20
Date: Fri, 16 Oct 2026 09:58:12 +0000
Message-ID: <574783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574783
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3072)

## [CVE-2026-55453](https://tracker.security.nixos.org/suggestions/by-id/55262) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55453))

**3.3 LOW** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**CUPS ipp backend status-line injection can update queue PPD and lead to conditional RCE as lp via foomatic-rip**
OpenPrinting CUPS is an open source printing system for Linux and other Unix-like operating systems. Prior to 2.4.20, the backend/ipp.c quote_string() function preserves carriage-return and line-feed characters in a remote printer-controlled marker-message before report_attr() writes the value to the scheduler status stream. The scheduler can parse an injected newline as a separate PPD: control line and persist an attacker-selected PPD keyword. The reporter demonstrated that a later print job on a Foomatic-backed queue could consume an injected FoomaticRIPCommandLine value and execute in the filter context as lp. This issue is fixed in version 2.4.20.

### References

- [https://github.com/OpenPrinting/cups/security/advisories/GHSA-7hqf-mfhx-7r3v](https://github.com/OpenPrinting/cups/security/advisories/GHSA-7hqf-mfhx-7r3v) (`x_refsource_CONFIRM`)
- [https://github.com/OpenPrinting/cups/commit/806e1b483096c51d59432468f4afdd7387d81dd7](https://github.com/OpenPrinting/cups/commit/806e1b483096c51d59432468f4afdd7387d81dd7) (`x_refsource_MISC`)
- [https://github.com/OpenPrinting/cups/commit/d41cf0616688721e9d435d54118c4c8a36ed596a](https://github.com/OpenPrinting/cups/commit/d41cf0616688721e9d435d54118c4c8a36ed596a) (`x_refsource_MISC`)
- [https://github.com/OpenPrinting/cups/releases/tag/v2.4.20](https://github.com/OpenPrinting/cups/releases/tag/v2.4.20) (`x_refsource_MISC`)

## [CVE-2026-61702](https://tracker.security.nixos.org/suggestions/by-id/55325) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-61702))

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

**OpenPrinting CUPS: root-side banner file disclosure**
OpenPrinting CUPS is an open source printing system for Linux and other Unix-like operating systems. Prior to 2.4.20, copy_banner() in scheduler/ipp.c uses the attacker-controlled IPP attributes-natural-language value as a directory component beneath DataDir/banners when processing a job-sheets banner. The job-sheets value must first match a registered banner basename, and the traversed path must contain a matching reachable basename; selecting an arbitrary target as demonstrated additionally requires pre-positioned path state such as a symlink with that basename. Subject to the scheduler's filesystem and sandbox access, path separators in the language value can escape the intended banner directory, make the root scheduler open the reachable file, and copy its bytes into a job-sheet spool object that a configured backend can deliver to an attacker-observable endpoint. This issue is fixed in version 2.4.20.

### References

- [https://github.com/OpenPrinting/cups/security/advisories/GHSA-gq9p-4w7m-2f5g](https://github.com/OpenPrinting/cups/security/advisories/GHSA-gq9p-4w7m-2f5g) (`x_refsource_CONFIRM`)
- [https://github.com/OpenPrinting/cups/commit/08a8a277ce2a8948a1af33552247a1ac53b72df3](https://github.com/OpenPrinting/cups/commit/08a8a277ce2a8948a1af33552247a1ac53b72df3) (`x_refsource_MISC`)
- [https://github.com/OpenPrinting/cups/commit/6650428234616a97d3298e0e2d4419c62c1339d2](https://github.com/OpenPrinting/cups/commit/6650428234616a97d3298e0e2d4419c62c1339d2) (`x_refsource_MISC`)
- [https://github.com/OpenPrinting/cups/releases/tag/v2.4.20](https://github.com/OpenPrinting/cups/releases/tag/v2.4.20) (`x_refsource_MISC`)

## [CVE-2026-55480](https://tracker.security.nixos.org/suggestions/by-id/55505) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55480))

**5.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**CUPS copy_model() creates a predictable PPD tempfile without O_EXCL/O_NOFOLLOW (symlink TOCTOU, lp → root)**
OpenPrinting CUPS is an open source printing system for Linux and other Unix-like operating systems. Prior to 2.4.20, copy_model() in scheduler/ipp.c creates a predictable TempDir/<connection-number>.ppd path in an lp-group-writable directory and opens it as root without O_EXCL or O_NOFOLLOW. Exploitation requires an lp-group process able to write that directory to predict the connection-derived name and plant a symlink before the root open, while a privileged add-printer or modify-printer operation using a model PPD triggers copy_model(). The reporter treats an existing lp foothold and the privileged operation as distinct prerequisites, while the maintainer assesses high privileges because installing the relevant filter or administering the printer requires root or print-administrator access. If the race succeeds, the root scheduler follows the symlink and truncates or overwrites a root-writable target with generated PPD data, compromising file integrity or availability. This issue is fixed in version 2.4.20.

### References

- [https://github.com/OpenPrinting/cups/security/advisories/GHSA-jj94-x3qh-ffp9](https://github.com/OpenPrinting/cups/security/advisories/GHSA-jj94-x3qh-ffp9) (`x_refsource_CONFIRM`)
- [https://github.com/OpenPrinting/cups/commit/98adfd855950e806508f961d5438ad32e26aac62](https://github.com/OpenPrinting/cups/commit/98adfd855950e806508f961d5438ad32e26aac62) (`x_refsource_MISC`)
- [https://github.com/OpenPrinting/cups/commit/f6a11dae0f0f3b748fbca931e237be03ffe8e48e](https://github.com/OpenPrinting/cups/commit/f6a11dae0f0f3b748fbca931e237be03ffe8e48e) (`x_refsource_MISC`)
- [https://github.com/OpenPrinting/cups/releases/tag/v2.4.20](https://github.com/OpenPrinting/cups/releases/tag/v2.4.20) (`x_refsource_MISC`)

## [CVE-2026-55467](https://tracker.security.nixos.org/suggestions/by-id/55747) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55467))

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**CUPS fax option values bypass the CVE-2026-34980 control-character sanitizer (incomplete fix)**
OpenPrinting CUPS is an open source printing system for Linux and other Unix-like operating systems. Prior to 2.4.20, the cupsdCreateJob option-string builder in scheduler/job.c maps attacker-controlled destination-uri and pre-dial-string values from a configured fax queue to the phone and faxPrefix options. Unlike ordinary IPP job attributes, these mapped fax values bypass the control-character sanitizer and are copied directly into the filter options argument. A user permitted to submit a job can therefore inject control characters into the downstream option stream. The reporter states that a downstream fax filter passing these values to a shell or modem command could execute code as lp, while the maintainer states that CUPS has no confidentiality or integrity impact because the only known code-executing filter is optional Foomatic and addressed separately, leaving possible disruption of the affected queue. This issue is fixed in version 2.4.20.

### References

- [https://github.com/OpenPrinting/cups/security/advisories/GHSA-69qc-prxg-h2c7](https://github.com/OpenPrinting/cups/security/advisories/GHSA-69qc-prxg-h2c7) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/OpenPrinting/cups/commit/0cf4e7814d6810ed3c454222bce3aa342d541681](https://github.com/OpenPrinting/cups/commit/0cf4e7814d6810ed3c454222bce3aa342d541681) (`x_refsource_MISC`)
- [https://github.com/OpenPrinting/cups/commit/a9e7e7a3a019d0fa063d29409d3f82e4c6d5a008](https://github.com/OpenPrinting/cups/commit/a9e7e7a3a019d0fa063d29409d3f82e4c6d5a008) (`x_refsource_MISC`)
- [https://github.com/OpenPrinting/cups/releases/tag/v2.4.20](https://github.com/OpenPrinting/cups/releases/tag/v2.4.20) (`x_refsource_MISC`)

## Affected packages

- `cups` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cups+in%3Atitle+-%3E+in%3Atitle))
  - 2.4.19@master
  - 2.4.14@release-25.05
  - 2.4.19@release-25.11
  - 2.4.19@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574783
