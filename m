From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreChat Affected by Arbitrary File Write via `execute_code` Artifact Filename Traversal
Date: Wed, 08 Apr 2026 12:12:18 +0000
Message-ID: <507883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507883
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34371](https://nvd.nist.gov/vuln/detail/CVE-2026-34371)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0963)

## Description

LibreChat is a ChatGPT clone with additional features. Prior to 0.8.4, LibreChat trusts the name field returned by the execute_code sandbox when persisting code-generated artifacts. On deployments using the default local file strategy, a malicious artifact filename containing traversal sequences (for example, ../../../../../app/client/dist/poc.txt) is concatenated into the server-side destination path and written with fs.writeFileSync() without sanitization. This gives any user who can trigger execute_code an arbitrary file write primitive as the LibreChat server user. This vulnerability is fixed in 0.8.4.

## References

- [https://github.com/danny-avila/LibreChat/security/advisories/GHSA-qrm5-r67f-6692](https://github.com/danny-avila/LibreChat/security/advisories/GHSA-qrm5-r67f-6692) (`x_refsource_CONFIRM`)

**6.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:N/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `librechat` (0.8.0@nixos-25.11, 0.8.4@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507883
