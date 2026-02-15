From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vaultwarden has Full Cipher Enumeration Ignoring Organization Collection Permissions
Date: Sun, 15 Feb 2026 13:28:30 +0000
Message-ID: <490663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490663
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26012](https://nvd.nist.gov/vuln/detail/CVE-2026-26012)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0230)

## Description

vaultwarden is an unofficial Bitwarden compatible server written in Rust, formerly known as bitwarden_rs. Prior to 1.35.3, a regular organization member can retrieve all ciphers within an organization, regardless of collection permissions. The endpoint /ciphers/organization-details is accessible to any organization member and internally uses Cipher::find_by_org to retrieve all ciphers. These ciphers are returned with CipherSyncType::Organization without enforcing collection-level access control. This vulnerability is fixed in 1.35.3.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `vaultwarden-mysql` (1.35.2@nixos-25.11, 1.35.2@nixos-unstable)
- `vaultwarden-sqlite` (1.35.2@nixos-25.11, 1.35.2@nixos-unstable)
- `vaultwarden-webvault` (2025.12.1.1@nixos-unstable)
- `vaultwarden-postgresql` (1.35.2@nixos-25.11, 1.35.2@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/dani-garcia/vaultwarden/security/advisories/GHSA-h265-g7rm-h337
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490663
