From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VideoLAN libaacs 0.7.0 through 0.12.0 Stack Buffer Overflow via aacs_resolve_path()
Date: Sat, 21 Nov 2026 12:44:31 +0000
Message-ID: <591272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591272
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3577)

## [CVE-2026-133306](https://tracker.security.nixos.org/suggestions/by-id/75376) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133306))

**7.3 HIGH** | CVSS:4.0/AV:L/AC:H/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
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
- Modified Attack Complexity (MAC): High (H)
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

**VideoLAN libaacs 0.7.0 through 0.12.0 Stack Buffer Overflow via aacs_resolve_path()**
VideoLAN libaacs 0.7.0 through 0.12.0 on non-macOS, non-Windows builds contains stack-based buffer overflows in aacs_resolve_path() in src/file/path.c from length checks against the wrong buffer. Local attackers can place a symlink with a long target on a disc path a user opens to overflow resolved_path[] and link[], crashing the process or potentially executing code if mitigations are bypassed.

### References

- [Patch Commit](https://code.videolan.org/videolan/libaacs/-/commit/6bbd2143603b785a9382aa8b20d7f328f7c1400e) (`patch`)
- https://code.videolan.org/videolan/libaacs/-/blob/0.12.0/src/file/path.c#L97 (`technical-description`)
- https://code.videolan.org/videolan/libaacs/-/blob/0.12.0/src/file/path.c#L132 (`technical-description`)
- https://code.videolan.org/videolan/libaacs/-/blob/0.12.0/src/file/path.c#L94 (`technical-description`)
- https://code.videolan.org/videolan/libaacs/-/blob/0.12.0/src/file/path.c#L127 (`technical-description`)
- https://code.videolan.org/videolan/libaacs/-/blob/0.12.0/Makefile.am#L51 (`technical-description`)
- https://code.videolan.org/videolan/libaacs (`product`)
- [VulnCheck Advisory: VideoLAN libaacs 0.7.0 through 0.12.0 Stack Buffer Overflow via aacs_resolve_path()](https://www.vulncheck.com/advisories/videolan-libaacs-0.7.0-through-0.12.0-stack-buffer-overflow-via-aacs-resolve-path) (`third-party-advisory`)

## Affected packages

- `libaacs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libaacs+in%3Atitle))
  - 0.11.1@master
  - 0.11.1@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591272
