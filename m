From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prowler: security issues < 5.36.0 (backport needed)
Date: Thu, 13 Aug 2026 07:12:15 +0000
Message-ID: <552156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552156
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2400)

## [CVE-2026-73264](https://nvd.nist.gov/vuln/detail/CVE-2026-73264)

**7.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Prowler: Server-Side Request Forgery (SSRF) in Lighthouse Provider**
Prowler is a cloud security platform. Prior to 5.33.1, an authenticated user with Lighthouse provider configuration access could supply an unvalidated base_url for the openai_compatible provider through POST /api/v1/lighthouse/providers and POST /api/v1/lighthouse/providers/{id}/connection, causing api/src/backend/tasks/jobs/lighthouse_providers.py to send outbound requests, including the API key in the Authorization header, to attacker-controlled or internal endpoints when client.models.list was called. This issue is fixed in version 5.33.1.

### References

- [https://github.com/prowler-cloud/prowler/security/advisories/GHSA-fhj4-q47f-w7mv](https://github.com/prowler-cloud/prowler/security/advisories/GHSA-fhj4-q47f-w7mv) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/prowler-cloud/prowler/pull/11928](https://github.com/prowler-cloud/prowler/pull/11928) (`x_refsource_MISC`)
- [https://github.com/prowler-cloud/prowler/pull/11940](https://github.com/prowler-cloud/prowler/pull/11940) (`x_refsource_MISC`)
- [https://github.com/prowler-cloud/prowler/commit/1c4d8e3e756ee04367353101af797004d1c0258f](https://github.com/prowler-cloud/prowler/commit/1c4d8e3e756ee04367353101af797004d1c0258f) (`x_refsource_MISC`)
- [https://github.com/prowler-cloud/prowler/commit/3f2e5929d9ff3c1a5d2fae49f8edd419ee99a8e2](https://github.com/prowler-cloud/prowler/commit/3f2e5929d9ff3c1a5d2fae49f8edd419ee99a8e2) (`x_refsource_MISC`)
- [https://github.com/prowler-cloud/prowler/releases/tag/5.33.1](https://github.com/prowler-cloud/prowler/releases/tag/5.33.1) (`x_refsource_MISC`)
- [https://github.com/prowler-cloud/prowler/releases/tag/5.34.0](https://github.com/prowler-cloud/prowler/releases/tag/5.34.0) (`x_refsource_MISC`)

### Affected packages

- `prowler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+prowler+in%3Atitle+-%3E+in%3Atitle))
  - 5.12.3@nixos-26.05
  - 5.31.1@nixos-unstable
Affected package maintainers: cc @fabaff

### Additional comment
```
Needs backport
```
## [CVE-2026-73263](https://nvd.nist.gov/vuln/detail/CVE-2026-73263)

**9.9 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Prowler: RCE on Prowler App workers via kubeconfig auth-provider cmd-path**
Prowler is a cloud security platform. Prior to 5.36.0, the Kubernetes provider connection test accepted kubeconfig_content containing a legacy gcp auth-provider with config.cmd-path and config.cmd-args because kubeconfig_contains_exec_auth in api/src/backend/api/v1/serializers.py checked only exec blocks, and POST /api/v1/providers/{id}/connection loaded it through config.load_kube_config_from_dict in prowler/providers/kubernetes/kubernetes_provider.py, causing kubernetes-python CommandTokenSource.token to run the attacker-supplied command through subprocess.Popen on the shared worker. This issue is fixed in version 5.36.0.

### References

- [https://github.com/prowler-cloud/prowler/security/advisories/GHSA-ccqh-6cjc-wp4j](https://github.com/prowler-cloud/prowler/security/advisories/GHSA-ccqh-6cjc-wp4j) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/prowler-cloud/prowler/pull/12091](https://github.com/prowler-cloud/prowler/pull/12091) (`x_refsource_MISC`)
- [https://github.com/prowler-cloud/prowler/commit/0b782fcb8c24ece7bd38deede2b8f13d8583e39c](https://github.com/prowler-cloud/prowler/commit/0b782fcb8c24ece7bd38deede2b8f13d8583e39c) (`x_refsource_MISC`)
- [https://github.com/prowler-cloud/prowler/releases/tag/5.36.0](https://github.com/prowler-cloud/prowler/releases/tag/5.36.0) (`x_refsource_MISC`)

### Affected packages

- `prowler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+prowler+in%3Atitle+-%3E+in%3Atitle))
  - 5.12.3@nixos-26.05
  - 5.31.1@nixos-unstable
Affected package maintainers: cc @fabaff

### Additional comment
```
Needs backport
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552156
