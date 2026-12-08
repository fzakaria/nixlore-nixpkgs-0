From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeRDP: security issues < 3.34.0
Date: Tue, 08 Dec 2026 13:57:29 +0000
Message-ID: <599268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599268
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3794)

## [CVE-2026-146593](https://tracker.security.nixos.org/suggestions/by-id/87045) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146593))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**FreeRDP before 3.34.0 Heap Out-of-Bounds Read via Smartcard SCardTransmit Reply**
FreeRDP before 3.34.0 contains a heap out-of-bounds read vulnerability in smartcard_Transmit_Call that allows malicious RDP servers to read client heap memory when smartcard redirection is enabled. Attackers can send ESTABLISHCONTEXT, CONNECT and a TRANSMIT with a small cbRecvLength, causing the unchecked full answer length to serialize heap bytes back to the server.

### References

- [FreeRDP 3.34.0 Release Notes](https://github.com/FreeRDP/FreeRDP/releases/tag/3.34.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-rhf8-6ghx-jf25)](https://github.com/FreeRDP/FreeRDP/security/advisories/GHSA-rhf8-6ghx-jf25) (`vendor-advisory`)
- https://github.com/FreeRDP/FreeRDP/commit/a4acb8abe00ebae3cb82d175951dcac459b17047 (`patch`)
- https://github.com/FreeRDP/FreeRDP/blob/3.33.1/libfreerdp/utils/smartcard_call.c#L1746-L1766 (`technical-description`)
- [VulnCheck Advisory: FreeRDP before 3.34.0 Heap Out-of-Bounds Read via Smartcard SCardTransmit Reply](https://www.vulncheck.com/advisories/freerdp-before-3.34.0-heap-out-of-bounds-read-via-smartcard-scardtransmit-reply) (`third-party-advisory`)

## [CVE-2026-146594](https://tracker.security.nixos.org/suggestions/by-id/87229) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146594))

**6.1 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:N/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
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

**FreeRDP before 3.34.0 Heap Buffer Overflow via MP3 Audio Decoding**
FreeRDP 2.0.0 before 3.34.0 contains a heap-based buffer overflow in freerdp_dsp_decode_mp3 that allows malicious RDP servers to corrupt client memory by sending oversized MP3 audio. Attackers can send an rdpsnd Wave PDU with roughly 30 KiB of low-bitrate MP3 so LAME writes attacker-chosen samples past the PCM heap buffer on clients with sound redirection enabled.

### References

- [FreeRDP 3.34.0 Release Notes](https://github.com/FreeRDP/FreeRDP/releases/tag/3.34.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-8g85-3hj3-97rg)](https://github.com/FreeRDP/FreeRDP/security/advisories/GHSA-8g85-3hj3-97rg) (`exploit`, `vendor-advisory`)
- https://github.com/FreeRDP/FreeRDP/blob/3.33.1/libfreerdp/codec/dsp.c#L574-L608 (`technical-description`)
- https://github.com/FreeRDP/FreeRDP/commit/006802a670c789cebcb9b7c0dd8421974f5c425e (`patch`)
- [VulnCheck Advisory: FreeRDP before 3.34.0 Heap Buffer Overflow via MP3 Audio Decoding](https://www.vulncheck.com/advisories/freerdp-before-3.34.0-heap-buffer-overflow-via-mp3-audio-decoding) (`third-party-advisory`)

## [CVE-2026-142099](https://tracker.security.nixos.org/suggestions/by-id/83522) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142099))

**2.1 LOW** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:N/VC:N/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**FreeRDP before 3.34.0 Use-After-Free via RDPDR Drive Hotplug Teardown**
FreeRDP before 3.34.0 contains a use-after-free vulnerability in the Windows RDPDR drive hotplug worker in rdpdr_main.c that occurs during channel teardown. When a session disconnects while the hotplug thread is still starting, drive_hotplug_thread_func() writes the window handle into the freed rdpdrPlugin structure, causing heap corruption or client crashes.

### References

- [FreeRDP 3.34.0 Release Notes](https://github.com/FreeRDP/FreeRDP/releases/tag/3.34.0) (`release-notes`)
- [GitHub Security Advisory (GHSA-gjfp-736x-92hj)](https://github.com/FreeRDP/FreeRDP/security/advisories/GHSA-gjfp-736x-92hj) (`exploit`, `vendor-advisory`)
- https://github.com/FreeRDP/FreeRDP/commit/c941dbfec3096cfb7c30317eb85fceeb50f704cb (`patch`)
- https://github.com/FreeRDP/FreeRDP/blob/3.33.1/channels/rdpdr/client/rdpdr_main.c#L440-L490 (`technical-description`)
- [VulnCheck Advisory: FreeRDP before 3.34.0 Use-After-Free via RDPDR Drive Hotplug Teardown](https://www.vulncheck.com/advisories/freerdp-before-3.34.0-use-after-free-via-rdpdr-drive-hotplug-teardown) (`third-party-advisory`)

## Affected packages

- `freerdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+freerdp+in%3Atitle))
  - 3.33.1@master
  - 3.33.1@release-26.05
  - 3.33.1@release-26.11

## Affected package maintainers

@DeimElias, @cizra

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599268
