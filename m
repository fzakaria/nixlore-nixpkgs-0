From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NiceGUI: Unauthenticated log-flood DoS via trailing slash on ESM and per-component resource routes
Date: Wed, 03 Jun 2026 06:23:25 +0000
Message-ID: <527431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527431
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-45554](https://nvd.nist.gov/vuln/detail/CVE-2026-45554)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1851)
- affected package maintainers: cc @fabaff

## Description

NiceGUI is a Python-based UI framework. Prior to version 3.12.0, two FastAPI routes that serve per-component static assets in NiceGUI accept a sub-path parameter that may resolve to a directory rather than a file. Requests that resolve to a directory raise an unhandled RuntimeError inside Starlette's FileResponse, which Uvicorn writes to the server log as a full traceback. Because the routes are reachable without authentication, a remote attacker can amplify log volume and consume disk and log-pipeline capacity on any publicly reachable NiceGUI server. This issue has been patched in version 3.12.0.

## References

- [https://github.com/zauberzeug/nicegui/security/advisories/GHSA-pq7c-x8g4-rvp6](https://github.com/zauberzeug/nicegui/security/advisories/GHSA-pq7c-x8g4-rvp6) (`x_refsource_CONFIRM`)
- [https://github.com/zauberzeug/nicegui/releases/tag/v3.12.0](https://github.com/zauberzeug/nicegui/releases/tag/v3.12.0) (`x_refsource_MISC`)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

Affected packages
- `python312Packages.nicegui` (3.1.0@nixos-25.11)
- `python313Packages.nicegui` (3.1.0@nixos-25.11, 3.8.0@nixos-unstable)
- `python314Packages.nicegui` (3.8.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527431
