From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caddy vulnerable to cross-origin config application via local admin API /load (caddy)
Date: Fri, 27 Feb 2026 10:41:39 +0000
Message-ID: <494679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494679
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27589](https://nvd.nist.gov/vuln/detail/CVE-2026-27589)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0353)

## Description

Caddy is an extensible server platform that uses TLS by default. Prior to version 2.11.1, the local caddy admin API (default listen `127.0.0.1:2019`) exposes a state-changing `POST /load` endpoint that replaces the entire running configuration. When origin enforcement is not enabled (`enforce_origin` not configured), the admin endpoint accepts cross-origin requests (e.g., from attacker-controlled web content in a victim browser) and applies an attacker-supplied JSON config. This can change the admin listener settings and alter HTTP server behavior without user intent. Version 2.11.1 contains a fix for the issue.

Affected packages
- `caddy` (2.10.2@nixos-25.11, 2.10.2@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/caddyserver/caddy/security/advisories/GHSA-879p-475x-rqh2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494679
