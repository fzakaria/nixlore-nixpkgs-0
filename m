From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HomeBox: Stored XSS via `javascript:` URI in Custom Entity Fields
Date: Sat, 07 Nov 2026 11:53:14 +0000
Message-ID: <584423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584423
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3383)

## [CVE-2026-75599](https://tracker.security.nixos.org/suggestions/by-id/67025) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-75599))

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**HomeBox: Stored XSS via `javascript:` URI in Custom Entity Fields**
HomeBox is a home inventory and organization system. Prior to 0.27.0, the maybeUrl() utility accepts markdown-style links in entity custom-field values without restricting the URL scheme, so an authenticated user can store a javascript: URI that is rendered as a clickable anchor on an item page. When another authenticated user clicks the link, attacker-controlled JavaScript executes in the victim's HomeBox origin, enabling session theft, account takeover, or data exfiltration. This issue is fixed in version 0.27.0.

### References

- [https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-h4x5-6587-jpwp](https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-h4x5-6587-jpwp) (`x_refsource_CONFIRM`)
- [https://github.com/sysadminsmedia/homebox/commit/d76b1c9b94e91cd74e56ef8a129325d70835471f](https://github.com/sysadminsmedia/homebox/commit/d76b1c9b94e91cd74e56ef8a129325d70835471f) (`x_refsource_MISC`)
- [https://github.com/sysadminsmedia/homebox/releases/tag/v0.27.0](https://github.com/sysadminsmedia/homebox/releases/tag/v0.27.0) (`x_refsource_MISC`)

## Affected packages

- `homebox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+homebox+in%3Atitle))
  - 0.26.2@master
  - 0.26.2@release-26.05

## Affected package maintainers

@tebriel, @PatrickDaG

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584423
