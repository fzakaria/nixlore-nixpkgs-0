From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPAC through 26.07.0 Heap Out-of-Bounds Read via gf_rtp_parse_amr
Date: Fri, 27 Nov 2026 14:01:41 +0000
Message-ID: <594184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594184
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3719)

## [CVE-2026-136194](https://tracker.security.nixos.org/suggestions/by-id/78905) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-136194))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**GPAC through 26.07.0 Heap Out-of-Bounds Read via gf_rtp_parse_amr**
GPAC through 26.07.0 contains a heap out-of-bounds read vulnerability in gf_rtp_parse_amr that allows remote RTP senders or malicious RTSP servers to read beyond packet buffers by sending crafted AMR/AMR-WB payloads. Attackers can send short packets whose TOC entries all set the F bit, causing out-of-bounds frame data to be copied into decoder output, disclosing memory or crashing the client.

### References

- https://github.com/gpac/gpac/pull/4069 (`issue-tracking`, `patch`)
- https://github.com/gpac/gpac/commit/3b85d68fd82f0fd761d200f6c25ee8c4d1484144 (`patch`)
- https://github.com/gpac/gpac/commit/a0d5502f3db890e48c6c10cc938438ad49ff4c5b (`patch`)
- https://github.com/gpac/gpac/blob/v26.07.0/src/ietf/rtp_depacketizer.c#L364-L398 (`technical-description`)
- [VulnCheck Advisory: GPAC through 26.07.0 Heap Out-of-Bounds Read via gf_rtp_parse_amr](https://www.vulncheck.com/advisories/gpac-through-26.07.0-heap-out-of-bounds-read-via-gf-rtp-parse-amr) (`third-party-advisory`)

## Affected packages

- `gpac` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac+in%3Atitle))
  - 26.07.0@master
  - 26.07.0@release-26.05
  - 26.07.0@release-26.11
- `gpac-unstable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac-unstable+in%3Atitle))
  - 26.07.0-unstable-2026-11-18@master
  - 26.07.0-unstable-2026-08-04@release-26.05
  - 26.07.0-unstable-2026-11-18@release-26.11

## Affected package maintainers

@thesn10, @mgdelacroix

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594184
