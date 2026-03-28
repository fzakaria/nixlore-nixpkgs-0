From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Traefik has Knative Ingress Rule Injection that Allows Host Restriction Bypass
Date: Sat, 28 Mar 2026 19:08:59 +0000
Message-ID: <504456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504456
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32695](https://nvd.nist.gov/vuln/detail/CVE-2026-32695)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0823)
- affected package maintainers: cc @djds, @vdemeester

## Description

Traefik is an HTTP reverse proxy and load balancer. Prior to versions 3.6.11 and 3.7.0-ea.2, Traefik's Knative provider builds router rules by interpolating user-controlled values into backtick-delimited rule expressions without escaping. In live cluster validation, Knative `rules[].hosts[]` was exploitable for host restriction bypass (for example `tenant.example.com`) || Host(`attacker.com`), producing a router that serves attacker-controlled hosts. Knative `headers[].exact` also allows rule-syntax injection and proves unsafe rule construction. In multi-tenant clusters, this can route unauthorized traffic to victim services and lead to cross-tenant traffic exposure. Versions 3.6.11 and 3.7.0-ea.2 patch the issue.

Affected packages
- `traefik` (3.6.10@nixos-25.11, 3.7.0-ea.1@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/traefik/traefik/security/advisories/GHSA-67jx-r9pv-98rj
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504456
