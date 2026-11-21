From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreChat: Unauthorized File Content Access via Chat Attachment file_id
Date: Sat, 21 Nov 2026 13:19:33 +0000
Message-ID: <591303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591303
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3602)

## [CVE-2026-54043](https://tracker.security.nixos.org/suggestions/by-id/77124) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-54043))

**6.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**LibreChat: Unauthorized File Content Access via Chat Attachment file_id**
LibreChat is an enhanced ChatGPT clone that supports multiple AI providers. Prior to 0.8.7, packages/data-schemas/src/methods/file.ts updateFileUsage accepts chat attachment files[].file_id values without restricting the lookup to the authenticated owner. An authenticated attacker who obtains another user's file identifier, including through GET /api/share/{shareId} for a shared conversation, can attach that file to a chat, causing extracted document text to enter the model context. The same operation can remove expiration metadata from the victim file. This issue is fixed in version 0.8.7.

### References

- [https://github.com/LibreChat-AI/LibreChat/security/advisories/GHSA-wwj3-x5mw-wq7x](https://github.com/LibreChat-AI/LibreChat/security/advisories/GHSA-wwj3-x5mw-wq7x) (`x_refsource_CONFIRM`)
- [https://github.com/LibreChat-AI/LibreChat/pull/13557](https://github.com/LibreChat-AI/LibreChat/pull/13557) (`x_refsource_MISC`)
- [https://github.com/LibreChat-AI/LibreChat/commit/75bbefb1c8561328eb8372e1a6ca94fc66ebcb45](https://github.com/LibreChat-AI/LibreChat/commit/75bbefb1c8561328eb8372e1a6ca94fc66ebcb45) (`x_refsource_MISC`)
- [https://github.com/LibreChat-AI/LibreChat/releases/tag/v0.8.7](https://github.com/LibreChat-AI/LibreChat/releases/tag/v0.8.7) (`x_refsource_MISC`)
- [https://www.librechat.ai/changelog/v0.8.7](https://www.librechat.ai/changelog/v0.8.7) (`x_refsource_MISC`)

## Affected packages

- `librechat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librechat+in%3Atitle))
  - 0.8.8@master
  - 0.8.6@release-26.05

## Affected package maintainers

@niklaskorz, @gepbird

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591303
