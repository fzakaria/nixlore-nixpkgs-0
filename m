From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: django-filer: Missing per-object authorization on `discard` and `edit_redirect` version transitions
Date: Thu, 19 Nov 2026 12:31:57 +0000
Message-ID: <590416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590416
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3552)

## [CVE-2026-69131](https://tracker.security.nixos.org/suggestions/by-id/74863) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-69131))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**django-filer: Missing per-object authorization on `discard` and `edit_redirect` version transitions**
django-filer is a file and image management application for Django. Prior to 3.5.0, the delete_files_or_folders action in filer/admin/folderadmin.py checks global Django model-level deletion permission but omits check_folder_edit_permissions and check_files_edit_permissions when FILER_ENABLE_PERMISSIONS is enabled. An authenticated staff user who has a global delete_file, delete_folder, or delete_image permission but is limited to read-only access by FolderPermission can therefore delete files, folders, and descendants from the restricted folder. Deployments using the default disabled per-folder permission system are not affected, and the issue does not create a read-confidentiality impact. This issue is fixed in version 3.5.0.

### References

- [https://github.com/django-cms/django-filer/security/advisories/GHSA-vf85-8ff2-3r9w](https://github.com/django-cms/django-filer/security/advisories/GHSA-vf85-8ff2-3r9w) (`x_refsource_CONFIRM`)
- [https://github.com/django-cms/django-filer/pull/1605](https://github.com/django-cms/django-filer/pull/1605) (`x_refsource_MISC`)
- [https://github.com/django-cms/django-filer/commit/29d20ec0de13d7f77fa2cea93166f8d50a3f508d](https://github.com/django-cms/django-filer/commit/29d20ec0de13d7f77fa2cea93166f8d50a3f508d) (`x_refsource_MISC`)
- [https://github.com/django-cms/django-filer/commit/742ba4c3094dd75e586ca3a05e6ad2703de4553b](https://github.com/django-cms/django-filer/commit/742ba4c3094dd75e586ca3a05e6ad2703de4553b) (`x_refsource_MISC`)
- [https://github.com/django-cms/django-filer/releases/tag/3.5.0](https://github.com/django-cms/django-filer/releases/tag/3.5.0) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.django-filer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.django-filer+in%3Atitle))
  - 3.4.4@master
  - 3.4.4@release-26.05
- `python314Packages.django-filer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.django-filer+in%3Atitle))
  - 3.4.4@master
  - 3.4.4@release-26.05

## Affected package maintainers

@onny

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590416
