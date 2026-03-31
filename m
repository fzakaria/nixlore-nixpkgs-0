From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibJWT has NULL/bounds validation in JWK octet and RSA PSS parsing
Date: Tue, 31 Mar 2026 11:51:18 +0000
Message-ID: <505281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505281
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33996](https://nvd.nist.gov/vuln/detail/CVE-2026-33996)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0840)
- affected package maintainers: cc @pnotequalnp

## Description

LibJWT is a C JSON Web Token Library. Starting in version 3.0.0 and prior to version 3.3.0, the JWK parsing for RSA-PSS did not protect against a NULL value when expecting to parse JSON string values. A specially crafted JWK file could exploit this behavior by using integers in places where the code expected a string. This was fixed in v3.3.0. A workaround is available. Users importing keys through a JWK file should not do so from untrusted sources. Use the `jwk2key` tool to check for validity of a JWK file. Likewise, if possible, do not use JWK files with RSA-PSS keys.

Affected packages
- `libjwt` (1.18.1@nixos-25.11, 1.18.1@nixos-unstable)

## Additional comment
```
https://github.com/benmcollins/libjwt/security/advisories/GHSA-ph96-hqpc-9f66
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505281
