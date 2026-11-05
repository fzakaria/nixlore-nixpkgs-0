From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radare2: Remote code execution when loading Pebble/SMD binary
Date: Thu, 05 Nov 2026 18:35:16 +0000
Message-ID: <583721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583721
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3347)

## [CVE-2026-108387](https://tracker.security.nixos.org/suggestions/by-id/66169) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-108387))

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

**radare2: Remote code execution when loading Pebble/SMD binary**
radare2 is a UNIX-like reverse engineering framework and command-line toolset. Prior to 6.2.2, attacker-controlled data from several binary format plugins could reach RBinInfo->bclass. Opening or analyzing a crafted Pebble or Sega Mega Drive binary could place a dbg:// URI in bclass, causing radare2 to reopen the input through the debug input/output plugin and ultimately pass attacker-controlled arguments to execvp(). This could execute commands with the privileges of the radare2 process without an explicit debugging command. This issue is fixed in version 6.2.2.

### References

- [https://github.com/radareorg/radare2/security/advisories/GHSA-px7c-gwvj-73vf](https://github.com/radareorg/radare2/security/advisories/GHSA-px7c-gwvj-73vf) (`x_refsource_CONFIRM`)
- [https://github.com/radareorg/radare2/issues/26600](https://github.com/radareorg/radare2/issues/26600) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/commit/59899e6b8b18772ce9460b4caa2ced7f257fae76](https://github.com/radareorg/radare2/commit/59899e6b8b18772ce9460b4caa2ced7f257fae76) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/commit/c9de154cafd788d66535435e43ad6a54aed7ea2a](https://github.com/radareorg/radare2/commit/c9de154cafd788d66535435e43ad6a54aed7ea2a) (`x_refsource_MISC`)
- [https://github.com/radareorg/radare2/releases/tag/6.2.2](https://github.com/radareorg/radare2/releases/tag/6.2.2) (`x_refsource_MISC`)

### Additional comment
```
Needs a backport on stable
```
## Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle))
  - 6.2.4@master
  - 6.1.8@release-26.05

## Affected package maintainers

@arkivm, @azahi, @makefu, @Mic92, @7c6f434c

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583721
