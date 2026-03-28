From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BuildKit Git URL subdir component can cause access to restricted files
Date: Sat, 28 Mar 2026 19:08:55 +0000
Message-ID: <504454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504454
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33748](https://nvd.nist.gov/vuln/detail/CVE-2026-33748)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0821)
- affected package maintainers: cc @developer-guy, @vdemeester

## Description

BuildKit is a toolkit for converting source code to build artifacts in an efficient, expressive and repeatable manner. Prior to version 0.28.1, insufficient validation of Git URL fragment subdir components may allow access to files outside the checked-out Git repository root. Possible access is limited to files on the same mounted filesystem. The issue has been fixed in version v0.28.1 The issue affects only builds that use Git URLs with a subpath component. As a workaround, avoid building Dockerfiles from untrusted sources or using the subdir component from an untrusted Git repository where the subdir component could point to a symlink.

Affected packages
- `buildkit` (0.25.2@nixos-25.11, 0.28.0@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/moby/buildkit/security/advisories/GHSA-4vrq-3vrq-g6gg
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504454
