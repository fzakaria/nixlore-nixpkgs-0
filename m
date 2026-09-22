From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inventree: security issues < 1.4.0
Date: Tue, 22 Sep 2026 05:55:04 +0000
Message-ID: <565734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565734
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2701)

## [CVE-2026-61744](https://nvd.nist.gov/vuln/detail/CVE-2026-61744)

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

**InvenTree: Barcode-scan API (`POST /api/barcode/`) returns full serialized object data without enforcing the model's view role**
InvenTree is an Open Source Inventory Management System. Prior to 1.4.0, POST /api/barcode/ accepts an attacker-synthesized internal JSON barcode containing a lowercase model label and integer primary key, while BarcodeView uses IsAuthenticatedOrReadScope and requires only authentication or a general read scope. The built-in barcode plugin selects the object with model.objects.get(pk=...), and InvenTreeBarcodeMixin.format_matched_response() returns the complete model serializer output as instance without checking the caller's per-model view role. A low-privilege user can enumerate primary keys for parts, stock, locations, supplier and manufacturer parts, orders, and builds to disclose commercially sensitive inventory, pricing, supplier, customer, and order data. This issue is fixed in version 1.4.0.

### References

- [https://github.com/inventree/InvenTree/security/advisories/GHSA-6pm3-m334-mr4j](https://github.com/inventree/InvenTree/security/advisories/GHSA-6pm3-m334-mr4j) (`x_refsource_CONFIRM`)
- [https://github.com/inventree/InvenTree/pull/12233](https://github.com/inventree/InvenTree/pull/12233) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/commit/f21bc2d06f906838e760d2face15cc50cc9df984](https://github.com/inventree/InvenTree/commit/f21bc2d06f906838e760d2face15cc50cc9df984) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/releases/tag/1.4.0](https://github.com/inventree/InvenTree/releases/tag/1.4.0) (`x_refsource_MISC`)

### Affected packages

- `inventree` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+inventree+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @kurogeek

## [CVE-2026-61747](https://nvd.nist.gov/vuln/detail/CVE-2026-61747)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**InvenTree: Authenticated IDOR in the data-import API exposes other users' imported rows (`row_data`/`data`) and column mappings**
InvenTree is an Open Source Inventory Management System. Prior to 1.4.0, the /api/importer/row/ and /api/importer/mapping/ endpoints do not scope DataImportRow and DataImportColumnMap querysets to the owner of the associated DataImportSession. Any authenticated user, including an account with no assigned roles, can supply another user's import session identifier and retrieve that session's row_data and data fields together with its column mappings. This exposes the full contents of data staged for import across users, although the InvenTree threat model treats authenticated instance users as trusted. This issue is fixed in version 1.4.0.

### References

- [https://github.com/inventree/InvenTree/security/advisories/GHSA-xjpv-cwpw-7qx8](https://github.com/inventree/InvenTree/security/advisories/GHSA-xjpv-cwpw-7qx8) (`x_refsource_CONFIRM`)
- [https://github.com/inventree/InvenTree/pull/12169](https://github.com/inventree/InvenTree/pull/12169) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/commit/3c17367e3c2b23631a5d1d7d9b7d93c4174b8eb1](https://github.com/inventree/InvenTree/commit/3c17367e3c2b23631a5d1d7d9b7d93c4174b8eb1) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/releases/tag/1.4.0](https://github.com/inventree/InvenTree/releases/tag/1.4.0) (`x_refsource_MISC`)

### Affected packages

- `inventree` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+inventree+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @kurogeek

## [CVE-2026-61749](https://nvd.nist.gov/vuln/detail/CVE-2026-61749)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**InvenTree: Administrative staff users can trigger Arbitrary File Read leading to Credential Disclosure**
InvenTree is an Open Source Inventory Management System. Prior to 1.4.0, privileged staff users who can author report or label templates can cause WeasyPrint report rendering to retrieve attacker-selected resources through the HTTP and HTTPS URL schemes or the local file URI scheme. The HTML(string=html).write_pdf() path does not provide a restricted url_fetcher, and attach_to_model=True stores the original generated PDF before later processing, allowing fetched local files or internal HTTP response bodies to be recovered from embedded attachments. This enables full-read server-side request forgery, arbitrary local file disclosure including application credentials, and possible compromise of a superuser account. This issue is fixed in version 1.4.0.

### References

- [https://github.com/inventree/InvenTree/security/advisories/GHSA-568x-qh23-wh8g](https://github.com/inventree/InvenTree/security/advisories/GHSA-568x-qh23-wh8g) (`x_refsource_CONFIRM`)
- [https://github.com/inventree/InvenTree/pull/12160](https://github.com/inventree/InvenTree/pull/12160) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/commit/2b4f3037703bd499e420b6904153f2b66878d61b](https://github.com/inventree/InvenTree/commit/2b4f3037703bd499e420b6904153f2b66878d61b) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/releases/tag/1.4.0](https://github.com/inventree/InvenTree/releases/tag/1.4.0) (`x_refsource_MISC`)

### Affected packages

- `inventree` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+inventree+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @kurogeek

## [CVE-2026-61745](https://nvd.nist.gov/vuln/detail/CVE-2026-61745)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**InvenTree: Missing authorization on machine restart endpoint allows any authenticated user to interrupt production equipment**
InvenTree is an Open Source Inventory Management System. Prior to 1.4.0, the POST /api/machine/{pk}/restart/ endpoint in src/backend/InvenTree/machine/api.py uses IsAuthenticatedOrReadScope without requiring the ADMIN role used by other machine management operations. Any authenticated user who lacks the ADMIN role, including a warehouse user with only the STOCK role, can cause MachineRestart to invoke registry.restart_machine() for any registered machine, resetting its status and interrupting active printing, scanning, or other machine operations. This issue is fixed in version 1.4.0.

### References

- [https://github.com/inventree/InvenTree/security/advisories/GHSA-c9wp-mw98-gfrj](https://github.com/inventree/InvenTree/security/advisories/GHSA-c9wp-mw98-gfrj) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/inventree/InvenTree/pull/12197](https://github.com/inventree/InvenTree/pull/12197) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/commit/29b8ed91d22e7471a75c1197cd8f45a13ad40fdd](https://github.com/inventree/InvenTree/commit/29b8ed91d22e7471a75c1197cd8f45a13ad40fdd) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/releases/tag/1.4.0](https://github.com/inventree/InvenTree/releases/tag/1.4.0) (`x_refsource_MISC`)

### Affected packages

- `inventree` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+inventree+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @kurogeek

## [CVE-2026-61746](https://nvd.nist.gov/vuln/detail/CVE-2026-61746)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**InvenTree: Plugin-settings GET endpoints are readable without authentication**
InvenTree is an Open Source Inventory Management System. Prior to 1.4.0, PluginSettingList, PluginAllSettingList, and PluginSettingDetail set GlobalSettingsPermissions without the IsAuthenticated permission used by the project default and equivalent global-settings endpoints. GlobalSettingsPermissions returns true for safe methods, while AuthRequiredMiddleware exempts /api/ paths, so an unauthenticated caller can retrieve plugin names, setting keys, descriptions, types, choices, and non-protected configuration values through /api/plugin/settings/ and the per-plugin settings endpoints. Protected secret values remain masked as three asterisks, limiting the issue to metadata and non-secret configuration disclosure. This issue is fixed in version 1.4.0.

### References

- [https://github.com/inventree/InvenTree/security/advisories/GHSA-45f6-v6jq-99f7](https://github.com/inventree/InvenTree/security/advisories/GHSA-45f6-v6jq-99f7) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/inventree/InvenTree/pull/12168](https://github.com/inventree/InvenTree/pull/12168) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/commit/6c18e6402005c0f105f88dfba4aaa11cf990a7e0](https://github.com/inventree/InvenTree/commit/6c18e6402005c0f105f88dfba4aaa11cf990a7e0) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/releases/tag/1.4.0](https://github.com/inventree/InvenTree/releases/tag/1.4.0) (`x_refsource_MISC`)

### Affected packages

- `inventree` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+inventree+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @kurogeek

## [CVE-2026-61748](https://nvd.nist.gov/vuln/detail/CVE-2026-61748)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**InvenTree: Report/Label print endpoints ignore per-model permissions**
InvenTree is an Open Source Inventory Management System. Prior to 1.4.0, ReportPrint at POST /api/report/print/ and LabelPrint at POST /api/report/label/print/ require authentication but do not call users.permissions.check_user_permission for the caller's per-model view role before selecting objects by primary key and rendering them with a chosen template. Because default templates exist for major business models and DataOutput stores the generated artifact for the requesting user, a role-less or unrelated-role account can enumerate object identifiers and download reports containing purchase, sales, part, bill-of-materials, stock, build, supplier, customer, pricing, and inventory data that the corresponding detail APIs would deny. This issue is fixed in version 1.4.0.

### References

- [https://github.com/inventree/InvenTree/security/advisories/GHSA-7w96-99fj-8g7x](https://github.com/inventree/InvenTree/security/advisories/GHSA-7w96-99fj-8g7x) (`x_refsource_CONFIRM`)
- [https://github.com/inventree/InvenTree/pull/12142](https://github.com/inventree/InvenTree/pull/12142) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/commit/73bfa53a35f67027132b9ef053d82aef033f7175](https://github.com/inventree/InvenTree/commit/73bfa53a35f67027132b9ef053d82aef033f7175) (`x_refsource_MISC`)
- [https://github.com/inventree/InvenTree/releases/tag/1.4.0](https://github.com/inventree/InvenTree/releases/tag/1.4.0) (`x_refsource_MISC`)

### Affected packages

- `inventree` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+inventree+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @kurogeek

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565734
