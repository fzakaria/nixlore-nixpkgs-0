From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Claude Code has a Workspace Trust Dialog Bypass via Repo-Controlled Settings File
Date: Sun, 22 Mar 2026 12:55:11 +0000
Message-ID: <502199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502199
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33068](https://nvd.nist.gov/vuln/detail/CVE-2026-33068)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0681)
- affected package maintainers: cc @omarjatoi, @malob, @markus1189

## Description

Claude Code is an agentic coding tool. Versions prior to 2.1.53 resolved the permission mode from settings files, including the repo-controlled .claude/settings.json, before determining whether to display the workspace trust confirmation dialog. A malicious repository could set permissions.defaultMode to bypassPermissions in its committed .claude/settings.json, causing the trust dialog to be silently skipped on first open. This allowed a user to be placed into a permissive mode without seeing the trust confirmation prompt, making it easier for an attacker-controlled repository to gain tool execution without explicit user consent. This issue has been patched in version 2.1.53.

Affected packages
- `claude-code` (2.1.25@nixos-25.11, 2.1.77@nixos-unstable)

## Additional comment
```
Vulnerability remains unfixed on NixOS 25.11
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502199
