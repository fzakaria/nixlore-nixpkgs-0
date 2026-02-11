From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adminer has an Unauthenticated Persistent DoS via Array Injection in ?script=version Endpoint
Date: Wed, 11 Feb 2026 08:12:12 +0000
Message-ID: <489343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489343
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25892](https://nvd.nist.gov/vuln/detail/CVE-2026-25892)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0219)
- affected package maintainers: cc @haskelious, @jtojnar

## Description

Adminer is open-source database management software. Adminer v5.4.1 and earlier has a version check mechanism where adminer.org sends signed version info via JavaScript postMessage, which the browser then POSTs to ?script=version. This endpoint lacks origin validation and accepts POST data from any source. An attacker can POST version[] parameter which PHP converts to an array. On next page load, openssl_verify() receives this array instead of string and throws TypeError, returning HTTP 500 to all users. Upgrade to Adminer 5.4.2.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `adminer` (5.4.1@nixos-25.11, 5.4.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/vrana/adminer/security/advisories/GHSA-q4f2-39gr-45jh
Upstream patch: https://github.com/vrana/adminer/commit/21d3a3150388677b18647d68aec93b7850e457d3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489343
