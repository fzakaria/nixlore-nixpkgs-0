From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libxml2: unbounded relaxng include recursion leading to stack overflow
Date: Fri, 16 Jan 2026 21:01:21 +0000
Message-ID: <480809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480809
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-0989](https://nvd.nist.gov/vuln/detail/CVE-2026-0989)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0015)
- affected package maintainers: cc @jtojnar, @hraban, @nagy, @lukego, @7c6f434c, @Uthar, @gepbird

## Description

A flaw was identified in the RelaxNG parser of libxml2 related to how external schema inclusions are handled. The parser does not enforce a limit on inclusion depth when resolving nested <include> directives. Specially crafted or overly complex schemas can cause excessive recursion during parsing. This may lead to stack exhaustion and application crashes, creating a denial-of-service risk.

CVSS CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack vector (AV): NETWORK
- Attack complexity (AC): HIGH
- Privileges required (PR): NONE
- User interaction (UI): NONE
- Scope (S): UNCHANGED
- Confidentiality impact (C): NONE
- Integrity impact (I): NONE
- Availability impact (A): LOW

Affected packages
- `libxml2` (2.13.8@nixos-25.05, 2.15.1@nixos-unstable)
- `libxml2_13` (2.13.8@nixos-unstable)

## Additional comment
```
Fix MR: https://gitlab.gnome.org/GNOME/libxml2/-/merge_requests/374
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480809
