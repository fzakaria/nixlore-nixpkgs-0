From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gensio 2.1.2 through 2.8.15 and 3.0.0 before 3.0.5 Heap Memory Disclosure via mux
Date: Tue, 08 Dec 2026 16:05:23 +0000
Message-ID: <599456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599456
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3924)

## [CVE-2026-145801](https://tracker.security.nixos.org/suggestions/by-id/86462) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145801))

**8.8 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**gensio 2.1.2 through 2.8.15 and 3.0.0 before 3.0.5 Heap Memory Disclosure via mux**
gensio 2.1.2 through 2.8.15 and 3.0.0 before 3.0.5 contains an integer underflow vulnerability in lib/gensio_mux.c that allows remote peers to read heap memory by closing a mux channel mid-write. Attackers can stall reading until a message is in flight then send MUX_CLOSE_CHANNEL, receiving up to 64 KB of heap memory before an assertion crash.

### References

- [gensio v3.0.5 Release Notes](https://github.com/cminyard/gensio/releases/tag/v3.0.5) (`release-notes`)
- [GitHub Security Advisory (GHSA-wj9x-vf3p-jwx4)](https://github.com/cminyard/gensio/security/advisories/GHSA-wj9x-vf3p-jwx4) (`vendor-advisory`)
- https://github.com/cminyard/gensio/blob/v3.0.4/lib/gensio_mux.c#L2449-L2464 (`technical-description`)
- https://github.com/cminyard/gensio/commit/fb51d16b01210f25e69324b58562deb0b306b2c4 (`patch`)
- [VulnCheck Advisory: gensio 2.1.2 through 2.8.15 and 3.0.0 before 3.0.5 Heap Memory Disclosure via mux](https://www.vulncheck.com/advisories/gensio-2.1.2-through-2.8.15-and-3.0.0-before-3.0.5-heap-memory-disclosure-via-mux) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599456
