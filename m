From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MP4v2 through 2.1.0 NULL Pointer Dereference via MP4RtpHintTrack::GetPayload
Date: Thu, 19 Nov 2026 12:32:00 +0000
Message-ID: <590417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590417
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3553)

## [CVE-2026-132753](https://tracker.security.nixos.org/suggestions/by-id/74880) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-132753))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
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
- Modified Attack Vector (MAV): Local (L)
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

**MP4v2 through 2.1.0 NULL Pointer Dereference via MP4RtpHintTrack::GetPayload**
MP4v2 through 2.1.0 contains a NULL pointer dereference vulnerability in MP4RtpHintTrack::GetPayload() in src/rtphint.cpp that passes an unchecked rtpmap value to strchr(). Attackers can supply a crafted MP4 file whose RTP hint track has a corrupted hinf atom to crash mp4info or applications calling MP4GetHintTrackRtpPayload().

### References

- https://github.com/TechSmith/mp4v2/issues/89 (`issue-tracking`)
- https://github.com/TechSmith/mp4v2/pull/96 (`patch`, `issue-tracking`)
- https://github.com/TechSmith/mp4v2/commit/dfa725e3fd099b085628f3c9d3033a5ca3461015 (`patch`)
- https://github.com/TechSmith/mp4v2/blob/8fb6e7ad592cc6da9d97ce027e7cc2d9bc503aeb/src/rtphint.cpp#L320-L326 (`technical-description`)
- https://github.com/sigdevel/pocs/blob/main/res/mp4v2/3/src_rtphint_cpp_325 (`exploit`)
- [VulnCheck Advisory: MP4v2 through 2.1.0 NULL Pointer Dereference via MP4RtpHintTrack::GetPayload](https://www.vulncheck.com/advisories/mp4v2-through-2.1.0-null-pointer-dereference-via-mp4rtphinttrack-getpayload) (`third-party-advisory`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `mp4v2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mp4v2+in%3Atitle))
  - 2.1.3@master
  - 5.0.1@release-26.05

## Affected package maintainers

@Anton-Latukha, @connor-grady

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590417
