From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n: security issues < 2.37.7
Date: Wed, 09 Sep 2026 12:55:50 +0000
Message-ID: <561599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561599
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2539)

## [CVE-2026-86085](https://nvd.nist.gov/vuln/detail/CVE-2026-86085)

**5.1 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:H/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**n8n: Cross-Tenant Project-Member PII Disclosure via Missing Per-Project Scope Check on Role Assignment Endpoints**
n8n is an open source workflow automation platform. Prior to 2.37.7 and 2.38.2, the /rest/roles/:slug/assignments and /rest/roles/:slug/assignments/:projectId/members endpoints checked only whether the caller could manage the role type. A caller with role:manageProject could name a project the caller could not list and obtain member names and email addresses. The affected controller is packages/cli/src/controllers/role.controller.ts, which omitted the project:list scope check. This issue is fixed in versions 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-cqr2-h44g-v75v](https://github.com/n8n-io/n8n/security/advisories/GHSA-cqr2-h44g-v75v) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86073](https://nvd.nist.gov/vuln/detail/CVE-2026-86073)

**5.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:A/VC:H/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**n8n: Per-Resource OAuth Consent Bypass via Unbound Refresh Token Resource Substitution**
n8n is an open source workflow automation platform. Prior to 2.37.7 and 2.38.1, the OAuth token endpoint bound an authorization code's first access token to the consented resource but did not bind its refresh token. Refreshing checked only that the requested resource was registered, not that it matched the original grant. An OAuth client approved for one workflow could substitute a different workflow URL in the resource parameter and obtain a valid token for an unapproved workflow accessible to the consenting user. This issue is fixed in versions 2.37.7 and 2.38.1.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-cw9w-vv67-hf73](https://github.com/n8n-io/n8n/security/advisories/GHSA-cw9w-vv67-hf73) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/pull/37122](https://github.com/n8n-io/n8n/pull/37122) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/pull/37588](https://github.com/n8n-io/n8n/pull/37588) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/commit/18458482861097a26f874f30ad7e8136e268475c](https://github.com/n8n-io/n8n/commit/18458482861097a26f874f30ad7e8136e268475c) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/commit/380788fd9a3264c83161e868026a98731d274d88](https://github.com/n8n-io/n8n/commit/380788fd9a3264c83161e868026a98731d274d88) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.1](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.1) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86077](https://nvd.nist.gov/vuln/detail/CVE-2026-86077)

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:L/VI:L/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**n8n: Anonymous Approval-Gate Bypass via Reused resumeToken over the Chat WebSocket**
n8n is an open source workflow automation platform. Prior to 2.37.7 and 2.38.2, the /chat WebSocket route accepted a resumeToken and resumed a paused execution without checking that the target node supported chat messages. An anonymous form submitter who received that token could reuse it on the chat route to release a Send-and-Wait, non-chat HITL, or Wait approval gate. The affected authorization logic is packages/cli/src/chat/chat-execution-manager.ts, where canResumeOverChat did not gate the resume target. This issue is fixed in versions 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-35jj-42hp-8gmq](https://github.com/n8n-io/n8n/security/advisories/GHSA-35jj-42hp-8gmq) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86081](https://nvd.nist.gov/vuln/detail/CVE-2026-86081)

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**n8n: Regular Expression Denial of Service in the Default Blocked-File-Pattern Match via a Git Node Clone Path**
n8n is an open source workflow automation platform. Prior to 1.123.76, 2.37.7, and 2.38.2, the Git node clone operation matched an attacker-controlled destination path against the default N8N_BLOCK_FILE_PATTERNS regular expression. The pattern ^(./).git(/.)$ allowed catastrophic backtracking and ran synchronously in the main n8n process. An authenticated workflow editor could therefore freeze the instance with one workflow execution; the affected default is declared in packages/@n8n/config/src/configs/security.config.ts. This issue is fixed in versions 1.123.76, 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-j535-v25q-vx3q](https://github.com/n8n-io/n8n/security/advisories/GHSA-j535-v25q-vx3q) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76](https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86995](https://nvd.nist.gov/vuln/detail/CVE-2026-86995)

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:L/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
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

**n8n: Git Node branch.<name>.remote Config Key Bypasses Sandbox Path Restriction, Enabling Local Git Repository Read**
n8n is an open source workflow automation platform. Prior to 1.123.76, 2.37.7, and 2.38.2, the Git node validated the repository parameter for fetch or pull, but setUpstream wrote a branch..remote value into repository configuration without validating it. A later fetch or pull resolved the remote from that configuration instead of the checked parameter. An authenticated workflow editor could therefore point Git at any local repository readable by the n8n process and receive its contents through packages/nodes-base/nodes/Git/GenericFunctions.ts. This issue is fixed in versions 1.123.76, 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-qgpw-8g46-w95v](https://github.com/n8n-io/n8n/security/advisories/GHSA-qgpw-8g46-w95v) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76](https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86994](https://nvd.nist.gov/vuln/detail/CVE-2026-86994)

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:L/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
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

**n8n: Cross-User Active Workflow ID and Lifecycle Event Disclosure via Missing userId Filter**
n8n is an open source workflow automation platform. Prior to 1.123.76, 2.37.7, and 2.38.2, the /rest/active-workflows endpoint returned every active workflow ID on the instance to any member regardless of sharing. Workflow activation, deactivation, and publication push events were also broadcast to clients that could not access the affected workflow, disclosing workflow IDs, version IDs, and activation error details. The affected paths include packages/cli/src/services/active-workflows.service.ts and packages/cli/src/workflows/workflow-push-notifier.service.ts. This issue is fixed in versions 1.123.76, 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-65xw-2v52-jhxc](https://github.com/n8n-io/n8n/security/advisories/GHSA-65xw-2v52-jhxc) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76](https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86076](https://nvd.nist.gov/vuln/detail/CVE-2026-86076)

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:H/VI:H/VA:H/SC:H/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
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

**n8n: Expression Sandbox Escape in Editor-UI Enables Stored Cross-User JavaScript Execution**
n8n is an open source workflow automation platform. Prior to 1.123.76, 2.37.7, and 2.38.2, the expression compiler sanitizer resolved through dynamically scoped this and did not reject reserved class member names. A class field named __sanitize could rebind the sanitizer and reach the Function constructor, enabling backend code execution and editor-preview JavaScript execution. The affected AST hook is PrototypeSanitizer in packages/workflow/src/expression-sandboxing.ts. This issue is fixed in versions 1.123.76, 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-hw8v-xxg5-vvvx](https://github.com/n8n-io/n8n/security/advisories/GHSA-hw8v-xxg5-vvvx) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76](https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86078](https://nvd.nist.gov/vuln/detail/CVE-2026-86078)

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**n8n: Prototype Pollution via Workflow Structure Summary Can Lead to Denial of Service**
n8n is an open source workflow automation platform. Prior to 2.37.7 and 2.38.2, the Instance AI workflow summary used node names and connection keys from stored workflows as ordinary object keys. A workflow submitted through the REST API could contain __proto__ or constructor, causing nested writes to reach Object.prototype in the main n8n process and disrupt later requests. The affected function is summarizeWorkflowStructure in packages/@n8n/instance-ai/src/tools/workflows/summarize-workflow.ts. This issue is fixed in versions 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-679f-58pq-4v2c](https://github.com/n8n-io/n8n/security/advisories/GHSA-679f-58pq-4v2c) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86079](https://nvd.nist.gov/vuln/detail/CVE-2026-86079)

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:N/SC:H/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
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

**n8n: Path Injection in Elasticsearch and ElasticSecurity Nodes via Unencoded Identifiers**
n8n is an open source workflow automation platform. Prior to 1.123.76, 2.37.7, and 2.38.2, the Elasticsearch and ElasticSecurity nodes interpolated workflow-controlled index and document identifiers directly into REST request paths. An identifier containing path separators or dot segments could select another index or a cluster administration endpoint under the stored Elasticsearch credential. The affected request construction includes packages/nodes-base/nodes/Elastic/Elasticsearch/GenericFunctions.ts and the missing toPathSegment encoding. This issue is fixed in versions 1.123.76, 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-f2cp-m7mv-8jpv](https://github.com/n8n-io/n8n/security/advisories/GHSA-f2cp-m7mv-8jpv) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76](https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86080](https://nvd.nist.gov/vuln/detail/CVE-2026-86080)

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**n8n: GitHub Trigger 422 Reuse Path Skips Webhook Secret Storage, Causing Signature Verification to Fail-Open**
n8n is an open source workflow automation platform. Prior to 1.123.76, 2.37.7, and 2.38.2, the GitHub Trigger generated a webhook secret but discarded it when GitHub returned HTTP 422 and the node reused an existing webhook. Workflow static data then retained webhookId without webhookSecret, and X-Hub-Signature-256 verification accepted deliveries without a stored secret. The affected logic includes packages/nodes-base/nodes/Github/GithubTriggerHelpers.ts and the 422 webhook reuse path. This issue is fixed in versions 1.123.76, 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-5m98-cgcr-xx3q](https://github.com/n8n-io/n8n/security/advisories/GHSA-5m98-cgcr-xx3q) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76](https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86075](https://nvd.nist.gov/vuln/detail/CVE-2026-86075)

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**n8n: Unauthenticated Persistent Storage Exhaustion via OAuth Dynamic Client Registration Endpoint**
n8n is an open source workflow automation platform. Prior to 2.37.7 and 2.38.2, the OAuth Dynamic Client Registration endpoint bounded redirect_uris but accepted arbitrarily large client_name and grant_types values. An unauthenticated remote caller could repeatedly persist oversized values in oauth_clients and exhaust database storage. The affected validation is in packages/cli/src/modules/oauth-server/oauth-server.service.ts, including MAX_CLIENT_NAME_LENGTH and MAX_GRANT_TYPES. This issue is fixed in versions 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-hh89-3r9w-qj3j](https://github.com/n8n-io/n8n/security/advisories/GHSA-hh89-3r9w-qj3j) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86996](https://nvd.nist.gov/vuln/detail/CVE-2026-86996)

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**n8n: Agent Workflow Tool Bypasses Sub-Workflow Caller Policy**
n8n is an open source workflow automation platform. Prior to 2.37.7 and 2.38.2, the workflow setting named This workflow can be called by was enforced by the Execute Workflow node but not when a workflow was attached to an Agent as a tool. A user able to build an Agent could invoke a restricted workflow and read its returned data. The affected path is packages/cli/src/modules/agents/tools/workflow-tool-factory.ts, where executeWorkflow omitted SubworkflowPolicyChecker.checkForProject. This issue is fixed in versions 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-7hgx-277f-7vmg](https://github.com/n8n-io/n8n/security/advisories/GHSA-7hgx-277f-7vmg) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86074](https://nvd.nist.gov/vuln/detail/CVE-2026-86074)

**5.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:A/VC:H/VI:N/VA:N/SC:L/SI:L/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): Low (L)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Low (L)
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

**n8n: Instance AI Credential Setup Accepts Unvalidated Probe URL from Fetched Content**
n8n is an open source workflow automation platform. Prior to 2.37.7 and 2.38.2, the Instance AI credential setup flow accepted a credential test or verification URL without checking that it matched the workflow node's origin. Attacker-controlled fetched content could influence that URL after a user injected it into the setup flow, causing authenticated requests, redirects, or probes to reach another origin. The affected logic includes packages/@n8n/instance-ai/src/tools/workflows/credential-utils.ts and the extractServiceOrigin origin derivation. This issue is fixed in versions 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-q5wm-mgqx-fv2f](https://github.com/n8n-io/n8n/security/advisories/GHSA-q5wm-mgqx-fv2f) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86082](https://nvd.nist.gov/vuln/detail/CVE-2026-86082)

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:N/VA:N/SC:L/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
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

**n8n: Domain-Restriction Bypass via Unguarded Model-Search Endpoint in OpenAI Chat Model Node**
n8n is an open source workflow automation platform. Prior to 1.123.76, 2.37.7, and 2.38.2, the OpenAI Chat Model node enforced credential allowed-domain restrictions for normal calls but not for the model-search dropdown. A workflow editor could set options.baseURL to an arbitrary host and make the searchModels path send the openAiApi credential there. The affected implementation is packages/@n8n/nodes-langchain/nodes/llms/LMChatOpenAi/methods/loadModels.ts, which omitted assertOpenAiCredentialAllowsUrl. This issue is fixed in versions 1.123.76, 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-34ff-336r-5q23](https://github.com/n8n-io/n8n/security/advisories/GHSA-34ff-336r-5q23) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76](https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86993](https://nvd.nist.gov/vuln/detail/CVE-2026-86993)

**5.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:H/UI:N/VC:H/VI:N/VA:N/SC:L/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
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

**n8n: Log Streaming Event Destinations Decrypt Generic-Auth Credentials Without Ownership Check**
n8n is an open source workflow automation platform. Prior to 1.123.76, 2.37.7, and 2.38.2, a Log Streaming event destination could reference a generic HTTP credential and decrypt whichever credential ID it named without an ownership check. A user with a custom global role carrying Log Streaming scopes could select a credential belonging to another project and send its decrypted secret to an attacker-controlled endpoint. The affected authorization boundary is packages/cli/src/modules/log-streaming.ee/destinations/destination-credentials-access.ts and the credential:read scope. This issue is fixed in versions 1.123.76, 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-pq6c-vh67-xpm3](https://github.com/n8n-io/n8n/security/advisories/GHSA-pq6c-vh67-xpm3) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76](https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86083](https://nvd.nist.gov/vuln/detail/CVE-2026-86083)

**7.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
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

**n8n: Expression Sandbox Escape via Shared Builtin Tampering and Code-Printer Injection Leads to Code Execution**
n8n is an open source workflow automation platform. Prior to 1.123.76, 2.37.7, and 2.38.2, the legacy expression engine generated source text by calling the mutable global JSON.stringify while printing synthetic string literals and interpolating timezone data. An expression could replace JSON.stringify and cause later generated source to contain executable attacker-controlled code. The affected code-generation paths include packages/@n8n/expression-runtime/src/bridge/isolated-vm-bridge.ts and packages/@n8n/tournament/src/ExpressionBuilder.ts, and the issue does not affect the vm expression engine. This issue is fixed in versions 1.123.76, 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-6xcw-7xm6-48c6](https://github.com/n8n-io/n8n/security/advisories/GHSA-6xcw-7xm6-48c6) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76](https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

## [CVE-2026-86084](https://nvd.nist.gov/vuln/detail/CVE-2026-86084)

**6.0 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:H/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): Low (L)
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
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**n8n: Disabled OIDC SSO Endpoints Remain Active and Issue Valid Sessions**
n8n is an open source workflow automation platform. Prior to 1.123.76, 2.37.7, and 2.38.2, the public OIDC login and callback endpoints completed authentication even when OIDC was not the enabled active authentication method. An Enterprise administrator who had configured and later disabled an identity provider still exposed a working route that could issue valid sessions. The affected logic is packages/cli/src/modules/sso-oidc/oidc.service.ee.ts, including generateLoginUrl and the callback flow that lacked assertOidcLoginEnabled. This issue is fixed in versions 1.123.76, 2.37.7 and 2.38.2.

### References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-pf83-w3f9-8m37](https://github.com/n8n-io/n8n/security/advisories/GHSA-pf83-w3f9-8m37) (`x_refsource_CONFIRM`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76](https://github.com/n8n-io/n8n/releases/tag/n8n@1.123.76) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7](https://github.com/n8n-io/n8n/releases/tag/n8n@2.37.7) (`x_refsource_MISC`)
- [https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2](https://github.com/n8n-io/n8n/releases/tag/n8n@2.38.2) (`x_refsource_MISC`)

### Affected packages

- `n8n` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+n8n+in%3Atitle+-%3E+in%3Atitle))
  - 2.27.4@nixos-26.05
  - 2.27.4@nixos-unstable
Affected package maintainers: cc @wrbbz, @AdrienLemaire, @sweenu, @gepbird

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561599
