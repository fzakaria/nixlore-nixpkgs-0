From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextflow: Incorrect default permissions in the nextflow auth login command
Date: Wed, 16 Sep 2026 11:42:52 +0000
Message-ID: <563872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563872
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2613)

## [CVE-2026-48722](https://nvd.nist.gov/vuln/detail/CVE-2026-48722)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Nextflow: Incorrect default permissions in the nextflow auth login command**
Nextflow is a DSL for data-driven computational pipelines. From 25.09.2-edge until 25.10.6 and 26.04.3, nextflow auth login writes Seqera Platform OIDC bearer tokens to ${NXF_HOME:-~/.nextflow}/seqera-auth.config through AuthCommandImpl.writeConfig in plugins/nf-tower/src/main/io/seqera/tower/plugin/auth/AuthCommandImpl.groovy without setting restrictive file permissions, allowing the default umask 022 to create the file with mode 0644. On a multi-user POSIX host, a local user who can traverse the victim's home directory can read seqera-auth.config and impersonate the victim against Seqera Platform within the token's scope. Single-user systems and headless CI runners that do not use the interactive login flow are not affected. This issue is fixed in 25.10.6 and 26.04.3.

### References

- [https://github.com/nextflow-io/nextflow/security/advisories/GHSA-92qf-fcph-v5wr](https://github.com/nextflow-io/nextflow/security/advisories/GHSA-92qf-fcph-v5wr) (`x_refsource_CONFIRM`)
- [https://github.com/nextflow-io/nextflow/pull/7182](https://github.com/nextflow-io/nextflow/pull/7182) (`x_refsource_MISC`)
- [https://github.com/nextflow-io/nextflow/commit/41a5f24afec8a6e9769a24cae5e08b5462fbfdc1](https://github.com/nextflow-io/nextflow/commit/41a5f24afec8a6e9769a24cae5e08b5462fbfdc1) (`x_refsource_MISC`)
- [https://github.com/nextflow-io/nextflow/commit/a2813c610a3e7f13d7a0a0b1b543b7ad47586eaa](https://github.com/nextflow-io/nextflow/commit/a2813c610a3e7f13d7a0a0b1b543b7ad47586eaa) (`x_refsource_MISC`)
- [https://github.com/nextflow-io/nextflow/releases/tag/v25.10.6](https://github.com/nextflow-io/nextflow/releases/tag/v25.10.6) (`x_refsource_MISC`)
- [https://github.com/nextflow-io/nextflow/releases/tag/v26.04.3](https://github.com/nextflow-io/nextflow/releases/tag/v26.04.3) (`x_refsource_MISC`)

### Affected packages

- `nextflow` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+nextflow+in%3Atitle+-%3E+in%3Atitle))
  - 25.10.2@nixos-26.05
  - 25.10.2@nixos-unstable
Affected package maintainers: cc @Etjean, @David-Moody, @mulatta

### Additional comment
```
Needs something for 26.05.
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563872
