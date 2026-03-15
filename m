From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ReDoS in multipart 1.3.0 - `parse_options_header()`
Date: Sun, 15 Mar 2026 17:05:22 +0000
Message-ID: <500144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500144
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-28356](https://nvd.nist.gov/vuln/detail/CVE-2026-28356)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0652)
- affected package maintainers: cc @dotlambda

## Description

multipart is a fast multipart/form-data parser for python. Prior to 1.2.2, 1.3.1 and 1.4.0-dev, the parse_options_header() function in multipart.py uses a regular expression with an ambiguous alternation, which can cause exponential backtracking (ReDoS) when parsing maliciously crafted HTTP or multipart segment headers. This can be abused for denial of service (DoS) attacks against web applications using this library to parse request headers or multipart/form-data streams. The issue is fixed in 1.2.2, 1.3.1 and 1.4.0-dev.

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
- `python312Packages.multipart` (1.3.0@nixos-25.11)
- `python313Packages.multipart` (1.3.0@nixos-25.11, 1.3.0@nixos-unstable)
- `python314Packages.multipart` (1.3.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/defnull/multipart/security/advisories/GHSA-p2m9-wcp5-6qw3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500144
