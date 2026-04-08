From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lupa has a Sandbox escape and RCE due to incomplete attribute_filter enforcement in getattr / setattr
Date: Wed, 08 Apr 2026 12:19:17 +0000
Message-ID: <507893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507893
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34444](https://nvd.nist.gov/vuln/detail/CVE-2026-34444)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0973)
- affected package maintainers: cc @fabaff

## Description

Lupa integrates the runtimes of Lua or LuaJIT2 into CPython. In 2.6 and earlier, attribute_filter is not consistently applied when attributes are accessed through built-in functions like getattr and setattr. This allows an attacker to bypass the intended restrictions and eventually achieve arbitrary code execution.

## References

- [https://github.com/scoder/lupa/security/advisories/GHSA-69v7-xpr6-6gjm](https://github.com/scoder/lupa/security/advisories/GHSA-69v7-xpr6-6gjm) (`x_refsource_CONFIRM`)

Affected packages
- `python312Packages.lupa` (2.5@nixos-25.11)
- `python313Packages.lupa` (2.5@nixos-25.11, 2.6@nixos-unstable)
- `python314Packages.lupa` (2.6@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507893
