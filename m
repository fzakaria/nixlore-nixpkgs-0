From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: homebox: security issues < 0.26.0 (needs port to stable)
Date: Tue, 22 Sep 2026 05:53:28 +0000
Message-ID: <565733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565733
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2700)

## [CVE-2026-48974](https://nvd.nist.gov/vuln/detail/CVE-2026-48974)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**HomeBox: Forced Group Membership Without Consent in Homebox AddMember Handler**
HomeBox is a home inventory and organization system. Prior to 0.26.0, POST /v1/groups/members invokes HandleGroupMemberAdd and GroupService.AddMember using a caller-supplied userID without requiring an owner role, an invitation token, target-user consent, or target-user notification. Any authenticated user can force another account into the caller's group, disclose the target user's email address and name through the resulting member list, and create the membership prerequisite used by a separate cross-group inventory-wipe vulnerability. This issue is fixed in version 0.26.0.

### References

- [https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-ffcw-whqh-hgqf](https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-ffcw-whqh-hgqf) (`x_refsource_CONFIRM`)
- [https://github.com/sysadminsmedia/homebox/commit/ed3216a80998dfd81d4418700696244144883160](https://github.com/sysadminsmedia/homebox/commit/ed3216a80998dfd81d4418700696244144883160) (`x_refsource_MISC`)
- [https://github.com/sysadminsmedia/homebox/releases/tag/v0.26.0](https://github.com/sysadminsmedia/homebox/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `homebox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+homebox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @tebriel, @PatrickDaG

## [CVE-2026-48826](https://nvd.nist.gov/vuln/detail/CVE-2026-48826)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**HomeBox: Cross-Group Inventory Wipe in Homebox via Global Owner Role and X-Tenant Header Switching**
HomeBox is a home inventory and organization system. Prior to 0.26.0, HandleWipeInventory in backend/app/api/handlers/v1/v1_ctrl_actions.go authorizes POST /v1/actions/wipe-inventory through the global ctx.User.IsOwner value instead of the caller's role in the active group, while the active group is selected through the X-Tenant request header. Because every self-registered user who creates a group receives the global owner value, a user who is also a member of another group can select that group with X-Tenant and permanently delete its complete inventory, which is not recoverable without external backups. This issue is fixed in version 0.26.0.

### References

- [https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-559j-7w3w-4fr7](https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-559j-7w3w-4fr7) (`x_refsource_CONFIRM`)
- [https://github.com/sysadminsmedia/homebox/commit/ed3216a80998dfd81d4418700696244144883160](https://github.com/sysadminsmedia/homebox/commit/ed3216a80998dfd81d4418700696244144883160) (`x_refsource_MISC`)
- [https://github.com/sysadminsmedia/homebox/releases/tag/v0.26.0](https://github.com/sysadminsmedia/homebox/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `homebox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+homebox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @tebriel, @PatrickDaG

## [CVE-2026-55473](https://nvd.nist.gov/vuln/detail/CVE-2026-55473)

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**HomeBox: Notifier SSRF guard misses NAT64 prefixes (64:ff9b::/96, 64:ff9b:1::/48) — generic:// URL reaches cloud metadata on NAT64 egress**
HomeBox is a home inventory and organization system. Prior to 0.26.0, the default-on BlockBogonNets and BlockCloudMetadata notifier SSRF protections in backend/internal/sys/validate/notifier_url.go do not inspect IPv4 destinations embedded in the NAT64 prefixes 64:ff9b::/96 and 64:ff9b:1::/48. An authenticated user can submit a generic:// notifier through POST /v1/notifiers or POST /v1/notifiers/test, and on a Homebox instance that egresses through NAT64/DNS64, the gateway can translate an accepted IPv6 destination to cloud metadata, localhost, or another internal IPv4 host. The notifier test path returns delivery result information, and Shoutrrr propagates the response, providing feedback that can disclose retrieved metadata such as temporary credentials. Without NAT64 egress, the crafted IPv6 destination is not routable, but the guard still incorrectly classifies it as safe. This issue is fixed in version 0.26.0.

### References

- [https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-r9pf-rg22-655m](https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-r9pf-rg22-655m) (`x_refsource_CONFIRM`)
- [https://github.com/sysadminsmedia/homebox/commit/42c52f7f7566b7fbd8017352187af20f552a4471](https://github.com/sysadminsmedia/homebox/commit/42c52f7f7566b7fbd8017352187af20f552a4471) (`x_refsource_MISC`)
- [https://github.com/sysadminsmedia/homebox/releases/tag/v0.26.0](https://github.com/sysadminsmedia/homebox/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `homebox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+homebox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @tebriel, @PatrickDaG

## [CVE-2026-48975](https://nvd.nist.gov/vuln/detail/CVE-2026-48975)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**HomeBox: Cross-Tenant IDOR in MaintenanceEntry Update and Delete Allows Tampering and Destruction of Any User's Maintenance   History in Homebox**
HomeBox is a home inventory and organization system. Prior to 0.26.0, MaintenanceEntryRepository.Update and MaintenanceEntryRepository.Delete in backend/internal/data/repo/repo_maintenance_entry.go use UpdateOneID(id) and DeleteOneID(id) without verifying that the maintenance entry belongs to the authenticated user's active group. An authenticated low-privileged user who knows or enumerates another tenant's maintenance-entry UUID can overwrite that record or permanently delete it. This issue is fixed in version 0.26.0.

### References

- [https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-7mr6-2wxw-27j9](https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-7mr6-2wxw-27j9) (`x_refsource_CONFIRM`)
- [https://github.com/sysadminsmedia/homebox/commit/ed3216a80998dfd81d4418700696244144883160](https://github.com/sysadminsmedia/homebox/commit/ed3216a80998dfd81d4418700696244144883160) (`x_refsource_MISC`)
- [https://github.com/sysadminsmedia/homebox/releases/tag/v0.26.0](https://github.com/sysadminsmedia/homebox/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `homebox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+homebox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @tebriel, @PatrickDaG

### Additional comment
```
Needs a backport
```
## [CVE-2026-48976](https://nvd.nist.gov/vuln/detail/CVE-2026-48976)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**HomeBox: Cross-Tenant IDOR in Notifier Update Leaks Shoutrrr Credentials and Allows Webhook Hijack**
HomeBox is a home inventory and organization system. Prior to 0.26.0, NotifierRepository.Update in backend/internal/data/repo/repo_notifier.go updates a notifier through UpdateOneID(id) without requiring the record's user ID to match the authenticated user. An authenticated user who supplies another tenant's notifier UUID to PUT /v1/notifiers/{id} can read the returned stored url, which may contain plaintext Shoutrrr credentials for Slack, SMTP, Telegram, Pushover, or Discord, and can replace the URL to redirect the victim's notifications to an attacker-controlled webhook. This issue is fixed in version 0.26.0.

### References

- [https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-mc8h-5c5v-37p7](https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-mc8h-5c5v-37p7) (`x_refsource_CONFIRM`)
- [https://github.com/sysadminsmedia/homebox/commit/ed3216a80998dfd81d4418700696244144883160](https://github.com/sysadminsmedia/homebox/commit/ed3216a80998dfd81d4418700696244144883160) (`x_refsource_MISC`)
- [https://github.com/sysadminsmedia/homebox/releases/tag/v0.26.0](https://github.com/sysadminsmedia/homebox/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `homebox` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+homebox+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @tebriel, @PatrickDaG

### Additional comment
```
Needs something for stable
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565733
