From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radare2 < 6.1.4 Command Injection via PDB Parser print_gvars()
Date: Thu, 16 Apr 2026 07:37:14 +0000
Message-ID: <510500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510500
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40499](https://nvd.nist.gov/vuln/detail/CVE-2026-40499)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1120)
- affected package maintainers: cc @Mic92, @arkivm, @7c6f434c, @azahi, @makefu

## Description

radare2 prior to version 6.1.4 contains a command injection vulnerability in the PDB parser's print_gvars() function that allows attackers to execute arbitrary commands by embedding a newline byte in the PE section header name field. Attackers can craft a malicious PDB file with specially crafted section names to inject r2 commands that are executed when the idp command processes the file.

## References

- https://blog.calif.io/p/mad-bugs-discovering-a-0-day-in-zero (`technical-description`, `exploit`)
- https://github.com/radareorg/radare2/pull/25731 (`issue-tracking`)
- https://github.com/radareorg/radare2/issues/25752 (`issue-tracking`)
- https://github.com/radareorg/radare2/commit/5590c87deeb7eb2a106fd7aab9ca88bfeebb7397 (`patch`)
- https://github.com/radareorg/radare2/releases/tag/6.1.4 (`release-notes`)

Affected packages
- `radare2` (6.1.2@nixos-25.11, 6.1.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510500
