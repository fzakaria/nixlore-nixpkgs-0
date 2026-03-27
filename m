From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firecrawl Playwright Service SSRF Protection Bypass via Missing Post-Redirect Validation
Date: Fri, 27 Mar 2026 11:36:53 +0000
Message-ID: <504038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504038
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32857](https://nvd.nist.gov/vuln/detail/CVE-2026-32857)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0787)
- affected package maintainers: cc @drupol

## Description

Firecrawl version 2.8.0 and prior contain a server-side request forgery (SSRF) protection bypass vulnerability in the Playwright scraping service where network policy validation is applied only to the initial user-supplied URL and not to subsequent redirect destinations. Attackers can supply an externally valid URL that passes validation and returns an HTTP redirect to an internal or restricted resource, allowing the browser to follow the redirect and fetch the final destination without revalidation, thereby gaining access to internal network services and sensitive endpoints. This issue is distinct from CVE-2024-56800, which describes redirect-based SSRF generally. This vulnerability specifically arises from a post-redirect enforcement gap in implemented SSRF protections, where validation is applied only to the initial request and not to the final redirected destination.

Affected packages
- `python312Packages.firecrawl-py` (1.15.0@nixos-25.11)
- `python313Packages.firecrawl-py` (1.15.0@nixos-25.11, 2.8.0@nixos-unstable)
- `python314Packages.firecrawl-py` (2.8.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/firecrawl/firecrawl/security/advisories/GHSA-vjp8-2wgg-p734
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504038
