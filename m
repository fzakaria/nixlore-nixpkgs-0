From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dalfox: Unauthenticated Remote Code Execution via `found-action` in Dalfox Server Mode
Date: Thu, 28 May 2026 17:50:54 +0000
Message-ID: <525272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525272
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-45087](https://nvd.nist.gov/vuln/detail/CVE-2026-45087)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1743)
- affected package maintainers: cc @fabaff

## Description

Dalfox is a powerful open-source XSS scanner and utility focused on automation. Prior to 2.13.0, when dalfox is started in REST API server mode (dalfox server), the server binds to 0.0.0.0:6664 by default and requires no API key unless the operator explicitly passes --api-key. Because model.Options — including FoundAction and FoundActionShell — is deserialized directly from attacker-supplied JSON in POST /scan, and because dalfox.Initialize explicitly propagates those two fields into the final scan options without stripping them, any unauthenticated caller who can reach the server port can supply an arbitrary shell command that the dalfox process will execute on the host whenever a scan finding is triggered. This vulnerability is fixed in 2.13.0.

## References

- [https://github.com/hahwul/dalfox/security/advisories/GHSA-v25v-m36w-jp4h](https://github.com/hahwul/dalfox/security/advisories/GHSA-v25v-m36w-jp4h) (`x_refsource_CONFIRM`)
- [https://github.com/hahwul/dalfox/releases/tag/v2.13.0](https://github.com/hahwul/dalfox/releases/tag/v2.13.0) (`x_refsource_MISC`)

**10.0 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

Affected packages
- `dalfox` (2.12.0@nixos-25.11, 2.13.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525272
