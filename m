From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Poppler 0.42.0 through 26.10.0 Stack Buffer Overflow via Decrypt::revision6Hash()
Date: Mon, 12 Oct 2026 19:46:29 +0000
Message-ID: <573333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573333
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2989)

## [CVE-2026-107705](https://tracker.security.nixos.org/suggestions/by-id/50144) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107705))

**8.3 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**Poppler 0.42.0 through 26.10.0 Stack Buffer Overflow via Decrypt::revision6Hash()**
Poppler 0.42.0 through 26.10.0 contains a stack-based buffer overflow in Decrypt::revision6Hash() that allows attackers controlling the password to overwrite stack memory when opening AESV3/R6 encrypted PDFs. Attackers can supply a password longer than 127 bytes through applications using the libpoppler, libpoppler-glib or C++ API to overflow the K1 and E buffers, crashing the process or corrupting memory.

### References

- https://gitlab.freedesktop.org/poppler/poppler/-/work_items/1814 (`issue-tracking`)
- https://gitlab.freedesktop.org/poppler/poppler/-/merge_requests/2398 (`patch`)
- https://gitlab.freedesktop.org/poppler/poppler/-/blob/poppler-26.10.0/poppler/Decrypt.cc#L1767 (`technical-description`)
- https://gitlab.freedesktop.org/poppler/poppler (`product`)
- [VulnCheck Advisory: Poppler 0.42.0 through 26.10.0 Stack Buffer Overflow via Decrypt::revision6Hash()](https://www.vulncheck.com/advisories/poppler-0.42.0-through-26.10.0-stack-buffer-overflow-via-decrypt-revision6hash) (`third-party-advisory`)

## Affected packages

- `poppler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+poppler+in%3Atitle+-%3E+in%3Atitle))
  - 26.09.0@master
  - 25.10.0@release-25.11
  - 26.06.0@release-26.05
- `poppler_gi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+poppler_gi+in%3Atitle+-%3E+in%3Atitle))
  - 26.09.0@master
  - 25.10.0@release-25.11
  - 26.06.0@release-26.05
- `poppler_min` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+poppler_min+in%3Atitle+-%3E+in%3Atitle))
  - 26.09.0@master
  - 25.10.0@release-25.11
  - 26.06.0@release-26.05
- `poppler-utils` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+poppler-utils+in%3Atitle+-%3E+in%3Atitle))
  - 26.09.0@master
  - 25.10.0@release-25.11
  - 26.06.0@release-26.05
- `libsForQt5.poppler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsForQt5.poppler+in%3Atitle+-%3E+in%3Atitle))
  - 26.09.0@master
  - 25.10.0@release-25.11
  - 26.06.0@release-26.05
- `kdePackages.poppler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kdePackages.poppler+in%3Atitle+-%3E+in%3Atitle))
  - 26.09.0@master
  - 25.10.0@release-25.11
  - 26.06.0@release-26.05
- `qt6Packages.poppler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+qt6Packages.poppler+in%3Atitle+-%3E+in%3Atitle))
  - 26.09.0@master
  - 25.10.0@release-25.11
  - 26.06.0@release-26.05

## Affected package maintainers

@jtojnar, @Hythera

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573333
