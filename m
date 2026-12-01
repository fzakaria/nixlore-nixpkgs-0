From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPAC through 26.07.0 Stack-Based Buffer Overflow via SDP_IsDynamicPayload
Date: Tue, 01 Dec 2026 20:54:19 +0000
Message-ID: <596271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596271
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3753)

## [CVE-2026-140037](https://tracker.security.nixos.org/suggestions/by-id/81933) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-140037))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**GPAC through 26.07.0 Stack-Based Buffer Overflow via SDP_IsDynamicPayload**
GPAC through 26.07.0 contains a stack-based buffer overflow in SDP_IsDynamicPayload() in src/ietf/sdp.c that allows attackers to overflow a 10-byte stack buffer via out-of-range rtpmap payload types. Attackers can supply a crafted SDP file or malicious RTSP DESCRIBE response with an oversized a=rtpmap payload type to crash GPAC, causing denial of service.

### References

- https://github.com/gpac/gpac (`product`)
- [GitHub Issue #4081](https://github.com/gpac/gpac/issues/4081) (`issue-tracking`)
- https://github.com/gpac/gpac/blob/v26.07.0/src/ietf/sdp.c#L437-L446 (`technical-description`)
- https://github.com/gpac/gpac/commit/496ac94c5f06a3d05e0d05c0fa6876b47530484a (`patch`)
- https://github.com/sigdevel/pocs/blob/main/res/gpac/MP4Box/234/234_SDP_IsDynamicPayload_ietf_sdp_c_450.sdp (`exploit`)
- [VulnCheck Advisory: GPAC through 26.07.0 Stack-Based Buffer Overflow via SDP_IsDynamicPayload](https://www.vulncheck.com/advisories/gpac-through-26.07.0-stack-based-buffer-overflow-via-sdp-isdynamicpayload) (`third-party-advisory`)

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

@mgdelacroix, @thesn10

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596271
