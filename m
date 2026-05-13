From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Granian: DoS via WSGI response header panic
Date: Wed, 13 May 2026 09:07:08 +0000
Message-ID: <519707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519707
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42545](https://nvd.nist.gov/vuln/detail/CVE-2026-42545)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1544)
- affected package maintainers: cc @lucastso10, @pbsds

## Description

Granian is a Rust HTTP server for Python applications. From 0.2.0 to 2.7.4, Granian aborts a worker process if a WSGI application returns an invalid HTTP response header name or value. The WSGI response conversion path uses .unwrap() on both the header name and header value constructors, so malformed output from the application becomes a process abort instead of a handled error. This vulnerability is fixed in 2.7.4.

## References

- [https://github.com/emmett-framework/granian/security/advisories/GHSA-f5p7-9fr5-8jmj](https://github.com/emmett-framework/granian/security/advisories/GHSA-f5p7-9fr5-8jmj) (`x_refsource_CONFIRM`)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

Affected packages
- `granian` (2.5.6@nixos-25.11, 2.7.2@nixos-unstable)
- `python312Packages.granian` (2.5.6@nixos-25.11)
- `python313Packages.granian` (2.5.6@nixos-25.11, 2.7.2@nixos-unstable)
- `python314Packages.granian` (2.7.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519707
