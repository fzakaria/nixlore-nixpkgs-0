From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPAC through 26.07.0 NULL Pointer Dereference in payt_set_param
Date: Tue, 08 Dec 2026 14:51:00 +0000
Message-ID: <599369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599369
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3870)

## [CVE-2026-145488](https://tracker.security.nixos.org/suggestions/by-id/85390) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145488))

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

**GPAC through 26.07.0 NULL Pointer Dereference in payt_set_param**
GPAC through 26.07.0 contains a NULL pointer dereference vulnerability that allows attackers to crash the process by supplying SDP fmtp parameters without values. Attackers can deliver a crafted .sdp file or a malicious RTSP DESCRIBE response whose a=fmtp line contains a bare parameter name, causing payt_set_param to dereference NULL and deny service.

### References

- https://github.com/gpac/gpac (`product`)
- https://github.com/gpac/gpac/issues/4079 (`issue-tracking`)
- https://github.com/gpac/gpac/commit/c14f82f862bbbdd98e3a3d6fd3a7df2f611fd30f (`patch`)
- https://github.com/gpac/gpac/blob/v26.07.0/src/ietf/rtp_depacketizer.c#L1255-L1276 (`technical-description`)
- [VulnCheck Advisory: GPAC through 26.07.0 NULL Pointer Dereference in payt_set_param](https://www.vulncheck.com/advisories/gpac-through-26.07.0-null-pointer-dereference-in-payt-set-param) (`third-party-advisory`)
- https://github.com/sigdevel/pocs/blob/main/res/gpac/MP4Box/232/232_payt_set_param_ietf_rtp_depacketizer_c_1290.sdp (`exploit`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599369
