From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PocketSphinx through 5.1.1 Heap Buffer Overflow via Model File Parsers
Date: Tue, 08 Dec 2026 14:03:58 +0000
Message-ID: <599284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599284
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3808)

## [CVE-2026-142205](https://tracker.security.nixos.org/suggestions/by-id/83329) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142205))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**PocketSphinx through 5.1.1 Heap Buffer Overflow via Model File Parsers**
PocketSphinx through 5.1.1 contains heap buffer overflow vulnerabilities in its acoustic model, language model and feature transform loaders because file-supplied counts and indices go unvalidated. Attackers can supply crafted model files that trigger out-of-bounds reads and writes in bin_mdef_read, read_mixw, gauden_param_read, feat_read_lda and ngrams_raw_read_dmp, causing crashes or code execution.

### References

- https://github.com/cmusphinx/pocketsphinx/blob/v5.1.1/src/bin_mdef.c#L486-L505 (`technical-description`)
- https://github.com/cmusphinx/pocketsphinx/blob/v5.1.1/src/lm/ngrams_raw.c#L330-L351 (`technical-description`)
- https://github.com/cmusphinx/pocketsphinx/blob/v5.1.1/src/s2_semi_mgau.c#L1140-L1185 (`technical-description`)
- [VulnCheck Advisory: PocketSphinx through 5.1.1 Heap Buffer Overflow via Model File Parsers](https://www.vulncheck.com/advisories/pocketsphinx-through-5.1.1-heap-buffer-overflow-via-model-file-parsers) (`third-party-advisory`)

## Affected packages

- `pocketsphinx` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pocketsphinx+in%3Atitle))
  - 5.1.1@master
  - 5.0.4@release-26.05
  - 5.1.1@release-26.11
- `python313Packages.pocketsphinx` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.pocketsphinx+in%3Atitle))
  - 5.1.1@master
  - 5.0.4@release-26.05
  - 5.1.1@release-26.11
- `python314Packages.pocketsphinx` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.pocketsphinx+in%3Atitle))
  - 5.1.1@master
  - 5.0.4@release-26.05
  - 5.1.1@release-26.11

## Affected package maintainers

@jopejoe1

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599284
