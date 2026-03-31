From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenFGA has an Authorization Bypass through cached keys
Date: Tue, 31 Mar 2026 11:53:10 +0000
Message-ID: <505315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505315
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33729](https://nvd.nist.gov/vuln/detail/CVE-2026-33729)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0874)
- affected package maintainers: cc @jlesquembre

## Description

OpenFGA is a high-performance and flexible authorization/permission engine built for developers and inspired by Google Zanzibar. In versions prior to 1.13.1, under specific conditions, models using conditions with caching enabled can result in two different check requests producing the same cache key. This can result in OpenFGA reusing an earlier cached result for a different request. Users are affected if the model has relations which rely on condition evaluation andncaching is enabled. OpenFGA v1.13.1 contains a patch.

Affected packages
- `openfga` (1.11.1@nixos-25.11, 1.12.1@nixos-unstable)

## Additional comment
```
https://github.com/openfga/openfga/security/advisories/GHSA-h6c8-cww8-35hf
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505315
