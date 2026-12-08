From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FCEUX through 2.8.0 Heap Buffer Overflow via IPS RLE Record in ApplyIPS()
Date: Tue, 08 Dec 2026 14:05:29 +0000
Message-ID: <599289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599289
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3813)

## [CVE-2026-142492](https://tracker.security.nixos.org/suggestions/by-id/83428) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142492))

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

**FCEUX through 2.8.0 Heap Buffer Overflow via IPS RLE Record in ApplyIPS()**
FCEUX through 2.8.0 contains a heap buffer overflow vulnerability in ApplyIPS() in src/file.cpp that allows attackers to write out of bounds by supplying a crafted IPS patch file with a zero-length RLE record. Attackers can distribute a ROM with a malicious sidecar .ips file that is auto-applied on open, writing 65536 chosen bytes at a chosen offset to corrupt heap memory and potentially execute code.

### References

- https://github.com/TASEmulators/fceux/pull/863 (`issue-tracking`, `patch`)
- https://github.com/TASEmulators/fceux/blob/v2.8.0/src/file.cpp#L99-L124 (`technical-description`)
- https://github.com/TASEmulators/fceux/commit/245b4190453a47e76814227facba320531cf0c51 (`patch`)
- [VulnCheck Advisory: FCEUX through 2.8.0 Heap Buffer Overflow via IPS RLE Record in ApplyIPS()](https://www.vulncheck.com/advisories/fceux-through-2.8.0-heap-buffer-overflow-via-ips-rle-record-in-applyips) (`third-party-advisory`)

## Affected packages

- `fceux` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fceux+in%3Atitle))
  - 2.8.0@master
  - 2.6.6-unstable-2026-04-13@release-26.05
  - 2.8.0@release-26.11
- `fceux-qt5` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fceux-qt5+in%3Atitle))
  - 2.8.0@master
  - 2.6.6-unstable-2026-04-13@release-26.05
  - 2.8.0@release-26.11
- `fceux-qt6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fceux-qt6+in%3Atitle))
  - 2.8.0@master
  - 2.6.6-unstable-2026-04-13@release-26.05
  - 2.8.0@release-26.11

## Affected package maintainers

@kuflierl

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599289
