From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fleet's unbounded request body read allows remote Denial of Service
Date: Sat, 28 Mar 2026 19:09:34 +0000
Message-ID: <504469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504469
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26061](https://nvd.nist.gov/vuln/detail/CVE-2026-26061)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0836)
- affected package maintainers: cc @LeSuisse, @asauzeau

## Description

Fleet is open source device management software. Prior to 4.81.0, Fleet contained multiple unauthenticated HTTP endpoints that read request bodies without enforcing a size limit. An unauthenticated attacker could exploit this behavior by sending large or repeated HTTP payloads, causing excessive memory allocation and resulting in a denial-of-service (DoS) condition. Version 4.81.0 patches the issue.

Affected packages
- `fleet` (4.81.0@nixos-25.11, 4.81.0@nixos-unstable)

## Additional comment
```
Advisory: https://github.com/fleetdm/fleet/security/advisories/GHSA-99hj-44vg-hfcp
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504469
