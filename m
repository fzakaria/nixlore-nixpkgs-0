From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BleachBit: Exploit File Delete to Escalate Privilege
Date: Tue, 22 Sep 2026 06:29:10 +0000
Message-ID: <565748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565748
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2712)

## [CVE-2026-55567](https://nvd.nist.gov/vuln/detail/CVE-2026-55567)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**BleachBit: Exploit File Delete to Escalate Privilege**
BleachBit cleans files to free disk space and to maintain privacy. Prior to 6.0.1, privileged Windows cleaning does not lock and validate a target's parent directory before deletion. A local unprivileged user can replace that directory with a Windows junction and use a native symlink to redirect the elevated deletion to an attacker-selected file. The arbitrary privileged file deletion can be combined with Windows Installer behavior to obtain local SYSTEM privileges. This issue is fixed in version 6.0.1.

### References

- [https://github.com/bleachbit/bleachbit/security/advisories/GHSA-vcjw-px28-5w94](https://github.com/bleachbit/bleachbit/security/advisories/GHSA-vcjw-px28-5w94) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/bleachbit/bleachbit/pull/1774](https://github.com/bleachbit/bleachbit/pull/1774) (`x_refsource_MISC`)
- [https://github.com/bleachbit/bleachbit/commit/ee128238e92c7192f0c4d6406b1bd0cd9155e7e0](https://github.com/bleachbit/bleachbit/commit/ee128238e92c7192f0c4d6406b1bd0cd9155e7e0) (`x_refsource_MISC`)
- [https://github.com/bleachbit/bleachbit/releases/tag/v6.0.1](https://github.com/bleachbit/bleachbit/releases/tag/v6.0.1) (`x_refsource_MISC`)

### Affected packages

- `bleachbit` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bleachbit+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @leonardoce, @mbprtpmnr

### Additional comment
```
Needs something for stable
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565748
