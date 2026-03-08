From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Defuddle: XSS via unescaped string interpolation in _findContentBySchemaText image tag
Date: Sun, 08 Mar 2026 03:55:11 +0000
Message-ID: <497794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497794
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-30830](https://nvd.nist.gov/vuln/detail/CVE-2026-30830)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0568)
- affected package maintainers: cc @surfaceflinger

## Description

Defuddle cleans up HTML pages. Prior to version 0.9.0, the _findContentBySchemaText method in src/defuddle.ts interpolates image src and alt attributes directly into an HTML string without escaping. An attacker can use a " in the alt attribute to break out of the attribute context and inject event handler. This issue has been patched in version 0.9.0.

Affected packages
- `defuddle-cli` (0.6.4@nixos-25.11, 0.6.4@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/kepano/defuddle/security/advisories/GHSA-5mq8-78gm-pjmq
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497794
