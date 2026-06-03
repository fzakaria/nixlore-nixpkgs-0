From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NiceGUI: Local file disclosure via Docutils file insertion in ui.restructured_text()
Date: Wed, 03 Jun 2026 06:34:08 +0000
Message-ID: <527439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527439
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-45553](https://nvd.nist.gov/vuln/detail/CVE-2026-45553)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1858)
- affected package maintainers: cc @fabaff

## Description

NiceGUI is a Python-based UI framework. Prior to version 3.12.0, ui.restructured_text() renders reStructuredText server-side with Docutils without disabling file insertion directives. When a NiceGUI application passes attacker-controlled content to ui.restructured_text(), an attacker can use standard Docutils directives (include, csv-table with :file:, raw with :file:) to read local files readable by the NiceGUI server process. Applications that only pass trusted static strings to ui.restructured_text() are not affected. This issue has been patched in version 3.12.0.

## References

- [https://github.com/zauberzeug/nicegui/security/advisories/GHSA-jfrm-rx66-g536](https://github.com/zauberzeug/nicegui/security/advisories/GHSA-jfrm-rx66-g536) (`x_refsource_CONFIRM`)
- [https://github.com/zauberzeug/nicegui/releases/tag/v3.12.0](https://github.com/zauberzeug/nicegui/releases/tag/v3.12.0) (`x_refsource_MISC`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

Affected packages
- `python312Packages.nicegui` (3.1.0@nixos-25.11)
- `python313Packages.nicegui` (3.1.0@nixos-25.11, 3.8.0@nixos-unstable)
- `python314Packages.nicegui` (3.8.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527439
