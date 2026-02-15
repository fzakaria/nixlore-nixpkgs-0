From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FrankenPHP affected by Path Confusion via Unicode casing in CGI path splitting allows execution of arbitrary files
Date: Sun, 15 Feb 2026 13:24:28 +0000
Message-ID: <490659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490659
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24895](https://nvd.nist.gov/vuln/detail/CVE-2026-24895)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0228)
- affected package maintainers: cc @gaelreyrol, @shyim

## Description

FrankenPHP is a modern application server for PHP. Prior to 1.11.2, FrankenPHP’s CGI path splitting logic improperly handles Unicode characters during case conversion. The logic computes the split index (for finding .php) on a lowercased copy of the request path but applies that byte index to the original path. Because strings.ToLower() in Go can increase the byte length of certain UTF-8 characters (e.g., Ⱥ expands when lowercased), the computed index may not align with the correct position in the original string. This results in an incorrect SCRIPT_NAME and SCRIPT_FILENAME, potentially causing FrankenPHP to execute a file other than the one intended by the URI. This vulnerability is fixed in 1.11.2.

Affected packages
- `frankenphp` (1.9.1@nixos-25.11, 1.11.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/php/frankenphp/security/advisories/GHSA-g966-83w7-6w38
Upstream patch: https://github.com/php/frankenphp/commit/04fdc0c1e8fde94e2c1ad86217e962c88d27c53e
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490659
