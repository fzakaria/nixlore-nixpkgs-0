From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gensio 2.8.15 and 3.0.0 through 3.0.4 Heap Buffer Overflow via msgdelim Filter
Date: Tue, 08 Dec 2026 16:05:33 +0000
Message-ID: <599458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599458
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3926)

## [CVE-2026-145800](https://tracker.security.nixos.org/suggestions/by-id/86501) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145800))

**8.2 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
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
- Modified User Interaction (MUI): None (N)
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

**gensio 2.8.15 and 3.0.0 through 3.0.4 Heap Buffer Overflow via msgdelim Filter**
gensio 2.8.15 and 3.0.0 through 3.0.4 contain a heap buffer overflow vulnerability in the msgdelim filter in lib/gensio_msgdelim.c that allows unauthenticated remote peers to write past the read buffer due to a CRC size mismatch. Attackers can send a message 2 bytes longer than readbuf to overwrite heap chunk metadata before CRC validation, causing the process to abort when the filter is freed.

### References

- [gensio v3.0.5 Release Notes](https://github.com/cminyard/gensio/releases/tag/v3.0.5) (`release-notes`)
- [GitHub Security Advisory (GHSA-9r8p-38wq-wh48)](https://github.com/cminyard/gensio/security/advisories/GHSA-9r8p-38wq-wh48) (`vendor-advisory`)
- https://github.com/cminyard/gensio/blob/v3.0.4/lib/gensio_msgdelim.c#L479-L491 (`technical-description`)
- https://github.com/cminyard/gensio/commit/87a40f29ded1aab54787b553fa939ea000ee8a0d (`patch`)
- [VulnCheck Advisory: gensio 2.8.15 and 3.0.0 through 3.0.4 Heap Buffer Overflow via msgdelim Filter](https://www.vulncheck.com/advisories/gensio-2.8.15-and-3.0.0-through-3.0.4-heap-buffer-overflow-via-msgdelim-filter) (`third-party-advisory`)

## Affected packages

- `gensio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gensio+in%3Atitle))
  - 3.0.2@master
  - 3.0.2@release-26.05
  - 3.0.2@release-26.11

## Affected package maintainers

@Emantor, @sarcasticadmin

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599458
