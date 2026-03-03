From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manipulated RunLengthDecode streams can exhaust RAM
Date: Tue, 03 Mar 2026 07:43:25 +0000
Message-ID: <496128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496128
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28351](https://nvd.nist.gov/vuln/detail/CVE-2026-28351)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0505)
- affected package maintainers: cc @javaes, @desiderius, @ambroisie

## Description

pypdf is a free and open-source pure-python PDF library. Prior to version 6.7.4, an attacker who uses this vulnerability can craft a PDF which leads to large memory usage. This requires parsing the content stream using the RunLengthDecode filter. This has been fixed in pypdf 6.7.4. As a workaround, consider applying the changes from PR #3664.

Affected packages
- `python312Packages.pypdf` (6.6.0@nixos-25.11)
- `python313Packages.pypdf` (6.6.0@nixos-25.11, 6.7.0@nixos-unstable)
- `python314Packages.pypdf` (6.7.0@nixos-unstable)
- `python312Packages.pypdf2` (pypdf2-3.0.1@nixos-25.11)
- `python312Packages.pypdf3` (pypdf3-1.0.6@nixos-25.11)
- `python313Packages.pypdf2` (pypdf2-3.0.1@nixos-25.11, pypdf2-3.0.1@nixos-unstable)
- `python313Packages.pypdf3` (pypdf3-1.0.6@nixos-25.11, pypdf3-1.0.6@nixos-unstable)
- `python314Packages.pypdf2` (pypdf2-3.0.1@nixos-unstable)
- `python314Packages.pypdf3` (pypdf3-1.0.6@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/kovidgoyal/calibre/security/advisories/GHSA-vhxc-r7v8-2xrw
Upstream patch: https://github.com/py-pdf/pypdf/commit/f309c6003746414dc7b5048c19e6d879ff2dc858
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496128
