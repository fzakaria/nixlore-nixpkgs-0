From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Vaultwarden:_Unauthorized_Access_via_Partial_Update_API_on_Anot?= =?utf-8?q?her_User=E2=80=99s_Cipher?=
Date: Thu, 05 Mar 2026 10:56:42 +0000
Message-ID: <496850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496850
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27898](https://nvd.nist.gov/vuln/detail/CVE-2026-27898)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0517)

## Description

Vaultwarden is an unofficial Bitwarden compatible server written in Rust, formerly known as bitwarden_rs. Prior to version 1.35.4, an authenticated regular user can specify another user’s cipher_id and call "PUT /api/ciphers/{id}/partial" Even though the standard retrieval API correctly denies access to that cipher, the partial update endpoint returns 200 OK and exposes cipherDetails (including name, notes, data, secureNote, etc.). This issue has been patched in version 1.35.4.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `vaultwarden` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)
- `vaultwarden-mysql` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)
- `vaultwarden-sqlite` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)
- `vaultwarden-postgresql` (1.35.4@nixos-25.11, 1.35.4@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/dani-garcia/vaultwarden/security/advisories/GHSA-w9f8-m526-h7fh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496850
