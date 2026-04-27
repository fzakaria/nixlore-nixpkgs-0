From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RClone: Unauthenticated operations/fsinfo allows attacker-controlled backend instantiation and local command execution
Date: Mon, 27 Apr 2026 08:37:42 +0000
Message-ID: <513929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513929
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41179](https://nvd.nist.gov/vuln/detail/CVE-2026-41179)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1275)
- affected package maintainers: cc @SuperSandro2000

## Description

Rclone is a command-line program to sync files and directories to and from different cloud storage providers. Starting in version 1.48.0 and prior to version 1.73.5, the RC endpoint `operations/fsinfo` is exposed without `AuthRequired: true` and accepts attacker-controlled `fs` input. Because `rc.GetFs(...)` supports inline backend definitions, an unauthenticated attacker can instantiate an attacker-controlled backend on demand. For the WebDAV backend, `bearer_token_command` is executed during backend initialization, making single-request unauthenticated local command execution possible on reachable RC deployments without global HTTP authentication. Version 1.73.5 patches the issue.

## References

- [https://github.com/rclone/rclone/security/advisories/GHSA-jfwf-28xr-xw6q](https://github.com/rclone/rclone/security/advisories/GHSA-jfwf-28xr-xw6q) (`x_refsource_CONFIRM`)

Affected packages
- `rclone` (1.72.1@nixos-25.11, 1.73.5@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513929
