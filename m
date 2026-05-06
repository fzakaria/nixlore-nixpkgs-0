From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quarkus authorization bypass via semicolon path normalization inconsistency
Date: Wed, 06 May 2026 07:51:10 +0000
Message-ID: <517206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517206
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39852](https://nvd.nist.gov/vuln/detail/CVE-2026-39852)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1416)
- affected package maintainers: cc @Vinetos

## Description

Quarkus is a Java framework for building cloud-native applications. In versions prior to 3.20.6.1, 3.27.3.1, 3.33.1.1, 3.35.1.1, 3.34.7, and 3.35.2, a path normalization inconsistency between the security layer and the routing layer allows unauthenticated or lower-privileged users to bypass HTTP path-based authorization policies. Quarkus's security layer performs authorization checks on the raw URL path which preserves matrix parameters (semicolons), while RESTEasy Reactive's routing layer strips matrix parameters before matching endpoints. An attacker can append a semicolon and arbitrary text to a request URL (e.g., /api/admin;anything) to bypass policies protecting /api/admin while still routing to the protected endpoint. This issue has been fixed in versions 3.20.6.1, 3.27.3.1, 3.33.1.1, 3.35.1.1, 3.34.7, and 3.35.2.

## References

- [https://github.com/quarkusio/quarkus/security/advisories/GHSA-rc95-pcm8-65v9](https://github.com/quarkusio/quarkus/security/advisories/GHSA-rc95-pcm8-65v9) (`x_refsource_CONFIRM`)

Affected packages
- `quarkus` (3.29.4@nixos-25.11, 3.34.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517206
