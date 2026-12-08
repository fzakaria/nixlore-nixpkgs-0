From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: django CMS: Paste-a-copy IDOR discloses unauthorized plugin content
Date: Tue, 08 Dec 2026 13:56:11 +0000
Message-ID: <599264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599264
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3790)

## [CVE-2026-137007](https://tracker.security.nixos.org/suggestions/by-id/86782) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-137007))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**django CMS: Paste-a-copy IDOR discloses unauthorized plugin content**
django CMS is an easy-to-use and developer-friendly enterprise content management system powered by Django. Prior to 5.0.10 and 5.1.1, the move_plugin admin endpoint, PlaceholderAdmin.move_plugin(), performs a paste instead of a move when a request sets move_a_copy, and copies an arbitrary plugin into a placeholder the requester controls without checking the requester's permission on the placeholder the plugin is copied from. The plugin is resolved from a client-supplied id by _get_plugin_from_id(), which performs no authorization, and _paste_plugin() and _paste_placeholder() check only the target placeholder through has_copy_from_clipboard_permission() and Placeholder.check_source(). In addition, UserSettings.has_placeholder_change_permission() and PlaceholderForeignKey.run_checks() grant every user permission on every clipboard rather than only the owner's clipboard. A staff user holding the Django add permission for a plugin model can therefore copy any plugin of that type, including plugins on other pages and sites, or the contents of another user's clipboard through the PlaceholderPlugin of that clipboard, into the attacker's own clipboard or another writable placeholder, where the copies persist and remain readable through the normal edit and preview UI. Exploitation requires an authenticated staff account but does not require CMS_PERMISSION=True or any per-page or per-placeholder permission setup, and integrity and availability are not affected. This is the same class of issue as GHSA-4xfr-4p46-gc6p, in a second pair of functions that the fix released in 5.0.8 did not cover. This issue is fixed in 5.0.10 and 5.1.1.

### References

- [https://github.com/django-cms/django-cms/pull/8746](https://github.com/django-cms/django-cms/pull/8746) (`x_refsource_MISC`)
- [https://github.com/django-cms/django-cms/pull/8757](https://github.com/django-cms/django-cms/pull/8757) (`x_refsource_MISC`)
- [https://github.com/django-cms/django-cms/releases/tag/5.1.1](https://github.com/django-cms/django-cms/releases/tag/5.1.1) (`x_refsource_MISC`)
- [https://github.com/django-cms/django-cms/releases/tag/5.0.10](https://github.com/django-cms/django-cms/releases/tag/5.0.10) (`x_refsource_MISC`)
- [https://github.com/django-cms/django-cms/security/advisories/GHSA-x6qc-fv74-f8r2](https://github.com/django-cms/django-cms/security/advisories/GHSA-x6qc-fv74-f8r2) (`x_refsource_CONFIRM`)
- [https://github.com/django-cms/django-cms/commit/373607d2e9d073c5f3787c9c1d99cec377a95657](https://github.com/django-cms/django-cms/commit/373607d2e9d073c5f3787c9c1d99cec377a95657) (`x_refsource_MISC`)
- [https://github.com/django-cms/django-cms/commit/55130261246916a62f579e62cdf59ab7a7a15912](https://github.com/django-cms/django-cms/commit/55130261246916a62f579e62cdf59ab7a7a15912) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.django-cms` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.django-cms+in%3Atitle))
  - 5.0.6@master
  - 5.0.6@release-26.05
  - 5.0.6@release-26.11
- `python314Packages.django-cms` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.django-cms+in%3Atitle))
  - 5.0.6@master
  - 5.0.6@release-26.05
  - 5.0.6@release-26.11

## Affected package maintainers

@onny

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599264
