From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radare2 < 6.1.4 Command Injection via PDB Parser Symbol Names
Date: Thu, 23 Apr 2026 09:35:04 +0000
Message-ID: <512726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512726
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40517](https://nvd.nist.gov/vuln/detail/CVE-2026-40517)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1255)
- affected package maintainers: cc @arkivm, @azahi, @Mic92, @7c6f434c, @makefu

## Description

radare2 prior to 6.1.4 contains a command injection vulnerability in the PDB parser's print_gvars() function that allows attackers to execute arbitrary commands by crafting a malicious PDB file with newline characters in symbol names. Attackers can inject arbitrary radare2 commands through unsanitized symbol name interpolation in the flag rename command, which are then executed when a user runs the idp command against the malicious PDB file, enabling arbitrary OS command execution through radare2's shell execution operator.

## References

- https://blog.calif.io/p/mad-bugs-discovering-a-0-day-in-zero (`technical-description`, `exploit`)
- https://github.com/radareorg/radare2/issues/25730 (`issue-tracking`)
- https://github.com/radareorg/radare2/pull/25731 (`patch`)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `radare2` (6.1.2@nixos-25.11, 6.1.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512726
