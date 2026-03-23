From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Halloy has a file transfer path traveral vulnerability
Date: Mon, 23 Mar 2026 12:54:48 +0000
Message-ID: <502608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502608
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32733](https://nvd.nist.gov/vuln/detail/CVE-2026-32733)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0717)
- affected package maintainers: cc @iivusly, @hexadecimalDinosaur, @fabaff

## Description

Halloy is an IRC application written in Rust. Prior to commit 0f77b2cfc5f822517a256ea5a4b94bad8bfe38b6, the DCC receive flow did not sanitize filenames from incoming `DCC SEND` requests. A remote IRC user could send a filename with path traversal sequences like `../../.ssh/authorized_keys` and the file would be written outside the user's configured `save_directory`. With auto-accept enabled this required zero interaction from the victim. Starting with commit 0f77b2cfc5f822517a256ea5a4b94bad8bfe38b6, all identified code paths sanitize filenames through a shared `sanitize_filename` function.

Affected packages
- `halloy` (2025.12@nixos-25.11, 2026.4@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/squidowl/halloy/security/advisories/GHSA-fqrv-rfg4-rv89
Upstream patch: https://github.com/squidowl/halloy/commit/0f77b2cfc5f822517a256ea5a4b94bad8bfe38b6
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502608
