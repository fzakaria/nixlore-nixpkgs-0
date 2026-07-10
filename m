From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-webui: security issues < 0.10.0
Date: Fri, 10 Jul 2026 11:04:58 +0000
Message-ID: <540287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540287
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2131)

## [CVE-2026-59220](https://nvd.nist.gov/vuln/detail/CVE-2026-59220)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Open WebUI: ReDoS in skill-mention regexes causes whole-instance DoS on default config**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. From 0.9.2 before 0.10.0, the SKILL_MENTION_RE and strip_re regular expressions in backend/open_webui/utils/middleware.py parsed <$skillId|label> skill mentions with overlapping quantifiers, allowing an authenticated chat message containing <$ without a closing > to trigger quadratic backtracking and block the asyncio event loop. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-ffpj-xv5c-p3gw](https://github.com/open-webui/open-webui/security/advisories/GHSA-ffpj-xv5c-p3gw) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/commit/61a26722155ec6ee1b629cf8dfcf975098c18331](https://github.com/open-webui/open-webui/commit/61a26722155ec6ee1b629cf8dfcf975098c18331) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59218](https://nvd.nist.gov/vuln/detail/CVE-2026-59218)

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

**Open WebUI: Account enumeration via observable login timing discrepancy**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. Prior to 0.10.0, the /api/v1/auths/signin endpoint looked users up by email and only ran bcrypt password verification when a credential existed, making registered-account attempts measurably slower than missing-email attempts and allowing unauthenticated account enumeration. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-7rw5-9f7q-xj36](https://github.com/open-webui/open-webui/security/advisories/GHSA-7rw5-9f7q-xj36) (`x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/26385](https://github.com/open-webui/open-webui/pull/26385) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/993e74912199c66c522f08ec81abe31d76985e39](https://github.com/open-webui/open-webui/commit/993e74912199c66c522f08ec81abe31d76985e39) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59212](https://nvd.nist.gov/vuln/detail/CVE-2026-59212)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Open WebUI: Model meta.knowledge read-only file access can be upgraded to file write/delete**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. From 0.9.6 before 0.10.0, _verify_knowledge_file_access only checked read access while file write and delete routes later trusted object-derived access through writable model meta.knowledge entries, allowing a user with read-only knowledge file access to upgrade to file write or delete operations. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-2xwm-4h2q-ggfx](https://github.com/open-webui/open-webui/security/advisories/GHSA-2xwm-4h2q-ggfx) (`x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/26032](https://github.com/open-webui/open-webui/pull/26032) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/17df0264929514599dbcb21c6578bcdfa204b04d](https://github.com/open-webui/open-webui/commit/17df0264929514599dbcb21c6578bcdfa204b04d) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59216](https://nvd.nist.gov/vuln/detail/CVE-2026-59216)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:C/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Open WebUI: Cross-user code-interpreter and tool execution via unvalidated Socket.IO event-caller session_id**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. Prior to 0.10.0, get_event_call delivered execute:python and execute:tool Socket.IO events to a client-supplied session_id after checking only that the session was connected, allowing authenticated users who learned another socket ID through ydoc:document:join to run code interpreter Python or tools in that user session. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-74h3-cxq7-vc5q](https://github.com/open-webui/open-webui/security/advisories/GHSA-74h3-cxq7-vc5q) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/25763](https://github.com/open-webui/open-webui/pull/25763) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/386ac958144dbbbf0aa6e268070d72b681a318aa](https://github.com/open-webui/open-webui/commit/386ac958144dbbbf0aa6e268070d72b681a318aa) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59226](https://nvd.nist.gov/vuln/detail/CVE-2026-59226)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Open WebUI: Scheduled automations continue after pending-user deactivation and stored model ACL revocation**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. From 0.9.0 before 0.10.0, execute_automation rehydrated automation owners without rechecking that they were still active or still had features.automations, and check_model_access only enforced private-model grants for the exact user role, allowing deactivated pending users to continue scheduled model execution. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-mvx4-532p-xfm9](https://github.com/open-webui/open-webui/security/advisories/GHSA-mvx4-532p-xfm9) (`x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/26047](https://github.com/open-webui/open-webui/pull/26047) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/920b655f4689e2118de928fbc936f6ebd4fed396](https://github.com/open-webui/open-webui/commit/920b655f4689e2118de928fbc936f6ebd4fed396) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59225](https://nvd.nist.gov/vuln/detail/CVE-2026-59225)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Open WebUI: Arena task endpoints can bypass underlying model access controls**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. From 0.8.12 before 0.10.0, an authenticated non-admin user with read access to an arena wrapper model can reach a restricted underlying model through task endpoints such as /api/v1/tasks/moa/completions. The normal chat route resolves arena models before the final chat dispatch and therefore re-checks the selected underlying model. The task routes call utils.chat.generate_chat_completion() directly. In that direct path, arena fallback resolution happens after the wrapper access check and then recurses with bypass_filter=True, skipping the selected submodel's access check. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-m3qf-58wf-w979](https://github.com/open-webui/open-webui/security/advisories/GHSA-m3qf-58wf-w979) (`x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/26046](https://github.com/open-webui/open-webui/pull/26046) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/dc4924b66e655b315e3be4430a3e51b7d5c20acc](https://github.com/open-webui/open-webui/commit/dc4924b66e655b315e3be4430a3e51b7d5c20acc) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59221](https://nvd.nist.gov/vuln/detail/CVE-2026-59221)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**open-webui terminal proxy path traversal guard bypass via 9x encoded traversal**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. From 0.9.6 before 0.10.0, _sanitize_proxy_path in backend/open_webui/routers/terminals.py decoded proxy paths only eight times, allowing a nine-times percent-encoded ../ traversal value to pass normalization checks and be decoded by the upstream terminal server. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-frvj-c5qp-xj4w](https://github.com/open-webui/open-webui/security/advisories/GHSA-frvj-c5qp-xj4w) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/26050](https://github.com/open-webui/open-webui/pull/26050) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/05098d25a58d03738e01c4e85e8852c3b4ad849c](https://github.com/open-webui/open-webui/commit/05098d25a58d03738e01c4e85e8852c3b4ad849c) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59222](https://nvd.nist.gov/vuln/detail/CVE-2026-59222)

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

**Open WebUI: /api/v1/channels/{id}/members exposes full user model including sensitive credentials**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. From 0.7.0 before 0.10.0, GET /api/v1/channels//members returned full UserModelResponse objects for channel members, including settings.ui.toolServers[].key and webhook configuration, allowing a normal channel participant to retrieve other users’ sensitive settings. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-gh7p-78x6-jw6m](https://github.com/open-webui/open-webui/security/advisories/GHSA-gh7p-78x6-jw6m) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/commit/fbcdcf146b99b5002705060a8243eee769108f9e](https://github.com/open-webui/open-webui/commit/fbcdcf146b99b5002705060a8243eee769108f9e) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59227](https://nvd.nist.gov/vuln/detail/CVE-2026-59227)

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

**Open WebUI: POST /api/v1/images/edit bypasses the global image-edit switch and the per-user image-generation permission**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. From 0.8.11 before 0.10.0, POST /api/v1/images/edit required only a verified account and did not enforce the global image-edit switch or the per-user image-generation permission, allowing a non-admin user to invoke server-side image editing with administrator-configured provider credentials. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-rqj7-6wrp-6g2g](https://github.com/open-webui/open-webui/security/advisories/GHSA-rqj7-6wrp-6g2g) (`x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/26009](https://github.com/open-webui/open-webui/pull/26009) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/e038bab66dec8d17212eec35b5cb6d6b785a4200](https://github.com/open-webui/open-webui/commit/e038bab66dec8d17212eec35b5cb6d6b785a4200) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59223](https://nvd.nist.gov/vuln/detail/CVE-2026-59223)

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

**Open WebUI: `WEB_FETCH_FILTER_LIST` host allow/block filter bypassable via URL path and non-label-boundary matching**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. Prior to 0.10.0, WEB_FETCH_FILTER_LIST matching compared configured host entries against URL strings and non-label-boundary suffixes, allowing path-based blocklist bypasses such as !internal.example.com in a URL path and sibling-domain matches that did not reflect the intended hostname policy. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-qg3f-8x3j-ggf2](https://github.com/open-webui/open-webui/security/advisories/GHSA-qg3f-8x3j-ggf2) (`x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/25949](https://github.com/open-webui/open-webui/pull/25949) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/087878ce848a4d828012068b5997dac480f43656](https://github.com/open-webui/open-webui/commit/087878ce848a4d828012068b5997dac480f43656) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59213](https://nvd.nist.gov/vuln/detail/CVE-2026-59213)

**3.5 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Open WebUI: Cross-user model-list exposure via static cache key in get_all_models (aiocache key= vs key_builder= misuse)**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. From 0.6.27 before 0.10.0, get_all_models handlers in routers/openai.py and routers/ollama.py passed a lambda to aiocache key instead of key_builder, causing permission-filtered per-user model lists to share a static cache entry and exposing one user’s model list to another caller during the TTL window. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-3wp3-xxj9-5jqq](https://github.com/open-webui/open-webui/security/advisories/GHSA-3wp3-xxj9-5jqq) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/25783](https://github.com/open-webui/open-webui/pull/25783) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/0fc630b34b2899599dabffffa012afd47599aa75](https://github.com/open-webui/open-webui/commit/0fc630b34b2899599dabffffa012afd47599aa75) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59715](https://nvd.nist.gov/vuln/detail/CVE-2026-59715)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:N/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Open WebUI: Unauthenticated WebSocket Access to Collaborative Document Handlers (ydoc:awareness:update, ydoc:document:leave)**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. From 0.6.16 before 0.10.0, the Socket.IO server is configured with always_connect=True. The ydoc:awareness:update and ydoc:document:leave Socket.IO handlers accepted collaborative-document events without requiring an authenticated user, allowing unauthorized manipulation of document collaboration state. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-gmfw-g93r-vg53](https://github.com/open-webui/open-webui/security/advisories/GHSA-gmfw-g93r-vg53) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/25946](https://github.com/open-webui/open-webui/pull/25946) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/22f2fe1ffb66c993dad1e0b2b35514acaed2370e](https://github.com/open-webui/open-webui/commit/22f2fe1ffb66c993dad1e0b2b35514acaed2370e) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59224](https://nvd.nist.gov/vuln/detail/CVE-2026-59224)

**8.0 HIGH** | CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Open WebUI: Terminal proxy forwards a spoofable, integrity-unbound user identity to the upstream (X-User-Id header and ws_terminal session_id query injection)**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. Prior to 0.10.0, backend/open_webui/routers/terminals.py built the ws_terminal upstream URL from an unencoded session_id and appended user_id as a query parameter, allowing query injection to make the terminal backend resolve another user identity; the HTTP proxy path also forwarded X-User-Id as an integrity-unbound identity claim. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-j657-m4c4-24jq](https://github.com/open-webui/open-webui/security/advisories/GHSA-j657-m4c4-24jq) (`x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/26042](https://github.com/open-webui/open-webui/pull/26042) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/5f3a628a8d291bb5d33e1a0b0c89fb62a2927934](https://github.com/open-webui/open-webui/commit/5f3a628a8d291bb5d33e1a0b0c89fb62a2927934) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59217](https://nvd.nist.gov/vuln/detail/CVE-2026-59217)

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

**Open WebUI: Upload `metadata.knowledge_id` bypasses the knowledge-base write-access check (read-only users can add files to KB)**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. Prior to 0.10.0, the file upload path accepted metadata.knowledge_id and auto-linked uploaded files to a target knowledge base without applying the write-access check used by /api/v1/knowledge//file/add, allowing read-only knowledge-base users to add arbitrary files. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-7r7x-gjvr-448g](https://github.com/open-webui/open-webui/security/advisories/GHSA-7r7x-gjvr-448g) (`x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/26001](https://github.com/open-webui/open-webui/pull/26001) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/b7626f05fb92b24ab923ad81a037071ebd5623d1](https://github.com/open-webui/open-webui/commit/b7626f05fb92b24ab923ad81a037071ebd5623d1) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59215](https://nvd.nist.gov/vuln/detail/CVE-2026-59215)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Open WebUI: Private channel messages can be disclosed through cross-channel thread parent_id binding**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. Prior to 0.10.0, channel thread parent and reply handling did not bind parent_id to the channel in the URL, allowing an authenticated user to reference a message from another private or DM channel and disclose thread context across channels. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-73x5-h92w-xc2j](https://github.com/open-webui/open-webui/security/advisories/GHSA-73x5-h92w-xc2j) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/pull/25766](https://github.com/open-webui/open-webui/pull/25766) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/commit/a66477b7104c5d141ce7bffaea424b43e7666ef1](https://github.com/open-webui/open-webui/commit/a66477b7104c5d141ce7bffaea424b43e7666ef1) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59214](https://nvd.nist.gov/vuln/detail/CVE-2026-59214)

**7.3 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Open WebUI: Stored web worker XSS via Pyodide**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. Prior to 0.10.0, Open WebUI runs client-side Python with Pyodide in a same-origin web worker, allowing stored chat payloads that use pyodide.http.pyfetch or the js module fetch and XMLHttpRequest APIs to issue authenticated same-origin requests when a victim clicks Run, which can reach admin-only endpoints and execute server-side code through configured tools. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-4r2p-27mh-5m22](https://github.com/open-webui/open-webui/security/advisories/GHSA-4r2p-27mh-5m22) (`x_refsource_CONFIRM`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

## [CVE-2026-59219](https://nvd.nist.gov/vuln/detail/CVE-2026-59219)

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Open WebUI: Realtime endpoints accept Redis-revoked JWTs after signout/backchannel logout**
Open WebUI is an extensible, feature-rich, and user-friendly self-hosted AI platform. From 0.9.0 before 0.10.0 with Redis configured, Socket.IO connect, user-join, join-channels, join-note, and the terminal websocket first-message authentication used decode_token without the Redis-backed is_valid_token revocation check, allowing revoked JWTs to continue authenticating realtime connections. This issue is fixed in version 0.10.0.

### References

- [https://github.com/open-webui/open-webui/security/advisories/GHSA-855v-hq7w-jmjw](https://github.com/open-webui/open-webui/security/advisories/GHSA-855v-hq7w-jmjw) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/open-webui/open-webui/commit/33b91bd8ae8a100a5a306c91441a7d0b422c4cde](https://github.com/open-webui/open-webui/commit/33b91bd8ae8a100a5a306c91441a7d0b422c4cde) (`x_refsource_MISC`)
- [https://github.com/open-webui/open-webui/releases/tag/v0.10.0](https://github.com/open-webui/open-webui/releases/tag/v0.10.0) (`x_refsource_MISC`)

### Affected packages

- `open-webui` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+open-webui+in%3Atitle+-%3E+in%3Atitle))
  - 0.9.5@nixos-26.05
  - 0.9.6@nixos-unstable
Affected package maintainers: cc @shivaraj-bh, @codgician

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540287
