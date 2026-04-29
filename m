From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Outline has IDOR in document share creation that allows unauthorized access to private documents across workspaces
Date: Wed, 29 Apr 2026 08:32:32 +0000
Message-ID: <514677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514677
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41649](https://nvd.nist.gov/vuln/detail/CVE-2026-41649)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1284)

## Description

Outline is a service that allows for collaborative documentation. The `shares.create` API endpoint starting in version 0.86.0 and prior to version 1.7.0 has an insecure direct object reference.. When both `collectionId` and `documentId` are provided in the request, the authorization logic only checks access to the collection, completely ignoring the document. This allows an authenticated attacker to generate a valid public share link for any document on the platform, including documents belonging to other workspaces. The full document contents can then be retrieved via the `documents.info` endpoint. Version 1.7.0 contains a patch.

## References

- [https://github.com/outline/outline/security/advisories/GHSA-23jj-rp48-w7q7](https://github.com/outline/outline/security/advisories/GHSA-23jj-rp48-w7q7) (`x_refsource_CONFIRM`)
- [https://github.com/outline/outline/commit/1b91a295e10f58a1088c54f533773788325ff460](https://github.com/outline/outline/commit/1b91a295e10f58a1088c54f533773788325ff460) (`x_refsource_MISC`)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `outline` (1.6.1@nixos-25.11, 1.6.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514677
