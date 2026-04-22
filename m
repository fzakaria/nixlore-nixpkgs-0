From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SFTP root escape via prefix-based path validation in goshs
Date: Wed, 22 Apr 2026 14:51:36 +0000
Message-ID: <512417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512417
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40876](https://nvd.nist.gov/vuln/detail/CVE-2026-40876)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1214)
- affected package maintainers: cc @matthiasbeyer, @SEIAROTg, @fabaff

## Description

goshs is a SimpleHTTPServer written in Go. Prior to 2.0.0-beta.6, goshs contains an SFTP root escape caused by prefix-based path validation. An authenticated SFTP user can read from and write to filesystem paths outside the configured SFTP root, which breaks the intended jail boundary and can expose or modify unrelated server files. The SFTP subsystem routes requests through sftpserver/sftpserver.go into DefaultHandler.GetHandler() in sftpserver/handler.go, which forwards file operations into readFile, writeFile, listFile, and cmdFile. All of those sinks rely on sanitizePath() in sftpserver/helper.go. helper.go uses a raw string-prefix comparison, not a directory-boundary check. Because of that, if the configured root is /tmp/goshsroot, then a sibling path such as /tmp/goshsroot_evil/secret.txt incorrectly passes validation since it starts with the same byte prefix. This vulnerability is fixed in 2.0.0-beta.6.

## References

- [https://github.com/patrickhener/goshs/security/advisories/GHSA-5h6h-7rc9-3824](https://github.com/patrickhener/goshs/security/advisories/GHSA-5h6h-7rc9-3824) (`x_refsource_CONFIRM`)

Affected packages
- `goshs` (2.0.0-beta.3@nixos-25.11, 2.0.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512417
