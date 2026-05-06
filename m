From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Claude Code arbitrary code execution via git worktree commondir trust dialog bypass
Date: Wed, 06 May 2026 06:26:51 +0000
Message-ID: <517149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517149
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40068](https://nvd.nist.gov/vuln/detail/CVE-2026-40068)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1375)
- affected package maintainers: cc @malob, @markus1189, @adeci, @oskarwires, @omarjatoi, @mirkolenz, @xiaoxiangmoe

## Description

In versions 2.1.63 through 2.1.83 of Claude Code, the folder trust determination logic used the git worktree commondir file without validating its contents. An attacker could craft a malicious repository with a commondir file pointing to a path the victim had previously trusted, causing Claude Code to bypass its trust confirmation dialog and immediately execute hooks defined in `.claude/settings.json`. Exploitation requires the victim to clone the malicious repository and run Claude Code within it, and the attacker must know or guess a path the victim had already trusted. This issue has been fixed in version 2.1.84.

## References

- [https://github.com/anthropics/claude-code/security/advisories/GHSA-q5hj-mxqh-vv77](https://github.com/anthropics/claude-code/security/advisories/GHSA-q5hj-mxqh-vv77) (`x_refsource_CONFIRM`)

Affected packages
- `claude-code` (2.1.81@nixos-25.11, 2.1.121@nixos-unstable)
- `claude-code-bin` (2.1.81@nixos-25.11, 2.1.121@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517149
