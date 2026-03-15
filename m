From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Traefik has a kubernetes gateway rule injection via unescaped backticks in HTTPRoute match values
Date: Sun, 15 Mar 2026 17:05:15 +0000
Message-ID: <500140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500140
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29777](https://nvd.nist.gov/vuln/detail/CVE-2026-29777)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0648)
- affected package maintainers: cc @djds, @vdemeester

## Description

Traefik is an HTTP reverse proxy and load balancer. Prior to 3.6.10, A tenant with write access to an HTTPRoute resource can inject backtick-delimited rule tokens into Traefik's router rule language via unsanitized header or query parameter match values. In shared gateway deployments, this can bypass listener hostname constraints and redirect traffic for victim hostnames to attacker-controlled backends. This vulnerability is fixed in 3.6.10.

Affected packages
- `traefik` (3.6.8@nixos-25.11, 3.6.10@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/traefik/traefik/security/advisories/GHSA-8q2w-wr49-whqj
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500140
