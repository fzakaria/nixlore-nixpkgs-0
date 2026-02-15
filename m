From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FrankenPHP leaks session data between requests in worker mode
Date: Sun, 15 Feb 2026 13:24:30 +0000
Message-ID: <490661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490661
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24894](https://nvd.nist.gov/vuln/detail/CVE-2026-24894)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0229)
- affected package maintainers: cc @gaelreyrol, @shyim

## Description

FrankenPHP is a modern application server for PHP. Prior to 1.11.2, when running FrankenPHP in worker mode, the $_SESSION superglobal is not correctly reset between requests. This allows a subsequent request processed by the same worker to access the $_SESSION data of the previous request (potentially belonging to a different user) before session_start() is called. This vulnerability is fixed in 1.11.2.

Affected packages
- `frankenphp` (1.9.1@nixos-25.11, 1.11.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/php/frankenphp/security/advisories/GHSA-r3xh-3r3w-47gp
Upstream patch: https://github.com/php/frankenphp/commit/24d6c991a7761b638190eb081deae258143e9735
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490661
