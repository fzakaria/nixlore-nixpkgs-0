From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?PyJWT_accepts_unknown_`crit`_header_extensions_(RFC_7515_=C2=A7?= =?utf-8?q?4.1.11_MUST_violation)?=
Date: Sun, 15 Mar 2026 17:05:19 +0000
Message-ID: <500142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500142
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-32597](https://nvd.nist.gov/vuln/detail/CVE-2026-32597)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0650)
- affected package maintainers: cc @prikhi

## Description

PyJWT is a JSON Web Token implementation in Python. Prior to 2.12.0, PyJWT does not validate the crit (Critical) Header Parameter defined in RFC 7515 §4.1.11. When a JWS token contains a crit array listing extensions that PyJWT does not understand, the library accepts the token instead of rejecting it. This violates the MUST requirement in the RFC. This vulnerability is fixed in 2.12.0.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `python312Packages.pyjwt` (2.10.1@nixos-25.11)
- `python313Packages.pyjwt` (2.10.1@nixos-25.11, 2.10.1@nixos-unstable)
- `python314Packages.pyjwt` (2.10.1@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/jpadilla/pyjwt/security/advisories/GHSA-752w-5fwx-jx9f
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500142
