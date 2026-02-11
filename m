From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Faraday affected by SSRF via protocol-relative URL host override in build_exclusive_url
Date: Wed, 11 Feb 2026 07:55:51 +0000
Message-ID: <489340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489340
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25765](https://nvd.nist.gov/vuln/detail/CVE-2026-25765)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0217)

## Description

Faraday is an HTTP client library abstraction layer that provides a common interface over many adapters. Prior to 2.14.1, Faraday's build_exclusive_url method (in lib/faraday/connection.rb) uses Ruby's URI#merge to combine the connection's base URL with a user-supplied path. Per RFC 3986, protocol-relative URLs (e.g. //evil.com/path) are treated as network-path references that override the base URL's host/authority component. This means that if any application passes user-controlled input to Faraday's get(), post(), build_url(), or other request methods, an attacker can supply a protocol-relative URL like //attacker.com/endpoint to redirect the request to an arbitrary host, enabling Server-Side Request Forgery (SSRF). This vulnerability is fixed in 2.14.1.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `rubyPackages.faraday`
- `rubyPackages_3_1.faraday`
- `rubyPackages_3_2.faraday`
- `rubyPackages_3_3.faraday` (2.14.0@nixos-25.11, 2.14.0@nixos-unstable)
- `rubyPackages_3_4.faraday` (2.14.0@nixos-25.11, 2.14.0@nixos-unstable)
- `rubyPackages_4_0.faraday` (2.14.0@nixos-25.11, 2.14.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/lostisland/faraday/security/advisories/GHSA-33mh-2634-fwr2
Upstream patch: https://github.com/lostisland/faraday/commit/a6d3a3a0bf59c2ab307d0abd91bc126aef5561bc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489340
