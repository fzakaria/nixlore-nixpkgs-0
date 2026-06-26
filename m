From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpm: security issues < 11.5.3, < 10.34.2
Date: Fri, 26 Jun 2026 10:40:54 +0000
Message-ID: <535579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535579
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1994)

## [CVE-2026-55487](https://nvd.nist.gov/vuln/detail/CVE-2026-55487)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**pnpm: manifest identity spoof satisfies allowBuilds and runs attacker lifecycle**
pnpm is a package manager. Prior to 10.34.2 and 11.5.3, the generic peer-suffix normalizer also stripped parenthesized text from git, URL, tarball, file, and other opaque locators. Approval for one source string could therefore authorize a different attacker-controlled source whose locator normalized to the same value. This vulnerability is fixed in 10.34.2 and 11.5.3.

### References

- [https://github.com/pnpm/pnpm/security/advisories/GHSA-5wx6-mg75-v57r](https://github.com/pnpm/pnpm/security/advisories/GHSA-5wx6-mg75-v57r) (`x_refsource_CONFIRM`, `exploit`)

### Affected packages

- `pnpm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.1@nixos-26.05
  - 11.5.2@nixos-unstable
- `pnpm_8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_8+in%3Atitle+-%3E+in%3Atitle))
  - 8.15.9@nixos-26.05
  - 8.15.9@nixos-unstable
- `pnpm_9` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_9+in%3Atitle+-%3E+in%3Atitle))
  - 9.15.9@nixos-26.05
  - 9.15.9@nixos-unstable
- `pnpm_10` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10+in%3Atitle+-%3E+in%3Atitle))
  - 10.33.4@nixos-26.05
  - 10.34.0@nixos-unstable
- `pnpm_11` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_11+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.1@nixos-26.05
  - 11.5.2@nixos-unstable
- `pnpm_10_29_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_29_2+in%3Atitle+-%3E+in%3Atitle))
  - 10.29.2@nixos-26.05
  - 10.29.2@nixos-unstable
Affected package maintainers: cc @gepbird, @Scrumplex

### Additional comment
```
Needs some backports and bumps for the 10.x branch
```
## [CVE-2026-55700](https://nvd.nist.gov/vuln/detail/CVE-2026-55700)

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**pnpm: stage download writes outside destination via manifest version traversal**
pnpm is a package manager. From 11.3.0 until 11.5.3, `pnpm stage download` derived a local filename from registry-controlled package name and version fields. A crafted manifest could escape the selected download directory and overwrite another reachable file. The merged fix validates both fields, derives one safe filename, and verifies the final destination before writing. This vulnerability is fixed in 11.5.3.

### References

- [https://github.com/pnpm/pnpm/security/advisories/GHSA-v23m-ccfg-pq9h](https://github.com/pnpm/pnpm/security/advisories/GHSA-v23m-ccfg-pq9h) (`x_refsource_CONFIRM`)
- [https://github.com/pnpm/pnpm/pull/12303](https://github.com/pnpm/pnpm/pull/12303) (`x_refsource_MISC`)

### Affected packages

- `pnpm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.1@nixos-26.05
  - 11.5.2@nixos-unstable
- `pnpm_11` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_11+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.1@nixos-26.05
  - 11.5.2@nixos-unstable
Affected package maintainers: cc @gepbird, @Scrumplex

### Additional comment
```
Needs some backports
```
## [CVE-2026-55698](https://nvd.nist.gov/vuln/detail/CVE-2026-55698)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**pnpm: Project env lockfile can short-circuit package-manager resolution and execute lockfile-selected pnpm bytes**
pnpm is a package manager. Prior to 10.34.2 and 11.5.3, pnpm can persist package-manager bootstrap metadata in the first YAML document of pnpm-lock.yaml. Before the patch, direct pnpm execution trusted an already resolved packageManagerDependencies entry when the committed env lockfile contained matching pnpm and @pnpm/exe versions. A malicious repository could therefore commit package-manager lockfile package records and snapshots that bypassed fresh package-manager resolution, then cause pnpm to install and execute bytes selected by that committed lockfile state during automatic version switching. This vulnerability is fixed in 10.34.2 and 11.5.3.

### References

- [https://github.com/pnpm/pnpm/security/advisories/GHSA-w466-c33r-3gjp](https://github.com/pnpm/pnpm/security/advisories/GHSA-w466-c33r-3gjp) (`x_refsource_CONFIRM`)

### Affected packages

- `pnpm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.1@nixos-26.05
  - 11.5.2@nixos-unstable
- `pnpm_8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_8+in%3Atitle+-%3E+in%3Atitle))
  - 8.15.9@nixos-26.05
  - 8.15.9@nixos-unstable
- `pnpm_9` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_9+in%3Atitle+-%3E+in%3Atitle))
  - 9.15.9@nixos-26.05
  - 9.15.9@nixos-unstable
- `pnpm_10` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10+in%3Atitle+-%3E+in%3Atitle))
  - 10.33.4@nixos-26.05
  - 10.34.0@nixos-unstable
- `pnpm_11` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_11+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.1@nixos-26.05
  - 11.5.2@nixos-unstable
- `pnpm_10_29_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_29_2+in%3Atitle+-%3E+in%3Atitle))
  - 10.29.2@nixos-26.05
  - 10.29.2@nixos-unstable
Affected package maintainers: cc @gepbird, @Scrumplex

### Additional comment
```
Needs some backports and bumps for the 10.x branch
```
## [CVE-2026-55180](https://nvd.nist.gov/vuln/detail/CVE-2026-55180)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**pnpm: Repository config can expand victim environment secrets into registry requests before scripts run**
pnpm is a package manager. Prior to 10.34.2 and 11.5.3, pnpm and pacquet expanded ${ENV_VAR} placeholders from repository-controlled .npmrc and pnpm-workspace.yaml into registry request destinations and registry credentials. A malicious repository could cause dependency resolution to send victim environment secrets to an attacker-selected registry before lifecycle scripts run. This vulnerability is fixed in 10.34.2 and 11.5.3.

### References

- [https://github.com/pnpm/pnpm/security/advisories/GHSA-3qhv-2rgh-x77r](https://github.com/pnpm/pnpm/security/advisories/GHSA-3qhv-2rgh-x77r) (`x_refsource_CONFIRM`, `exploit`)

### Affected packages

- `pnpm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.1@nixos-26.05
  - 11.5.2@nixos-unstable
- `pnpm_8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_8+in%3Atitle+-%3E+in%3Atitle))
  - 8.15.9@nixos-26.05
  - 8.15.9@nixos-unstable
- `pnpm_9` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_9+in%3Atitle+-%3E+in%3Atitle))
  - 9.15.9@nixos-26.05
  - 9.15.9@nixos-unstable
- `pnpm_10` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10+in%3Atitle+-%3E+in%3Atitle))
  - 10.33.4@nixos-26.05
  - 10.34.0@nixos-unstable
- `pnpm_11` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_11+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.1@nixos-26.05
  - 11.5.2@nixos-unstable
- `pnpm_10_29_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_29_2+in%3Atitle+-%3E+in%3Atitle))
  - 10.29.2@nixos-26.05
  - 10.29.2@nixos-unstable
Affected package maintainers: cc @gepbird, @Scrumplex

### Additional comment
```
Needs some backports and bumps for the 10.x branch
```
## [CVE-2026-55697](https://nvd.nist.gov/vuln/detail/CVE-2026-55697)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**pnpm: Repository-controlled configDependencies can select a pacquet native install engine**
pnpm is a package manager. Prior to 10.34.2 and 11.5.3, pnpm can install configDependencies declared in pnpm-workspace.yaml before command dispatch. Before the patch, a repository could declare pacquet or @pnpm/pacquet as a config dependency and pnpm treated that repository-controlled dependency as an install-engine opt-in. During install, pnpm resolved a platform-specific @pacquet/<platform>-<arch>/pacquet binary from node_modules/.pnpm-config/<packageName> and spawned it as the developer or CI user. This vulnerability is fixed in 10.34.2 and 11.5.3.

### References

- [https://github.com/pnpm/pnpm/security/advisories/GHSA-gj8w-mvpf-x27x](https://github.com/pnpm/pnpm/security/advisories/GHSA-gj8w-mvpf-x27x) (`x_refsource_CONFIRM`)

### Affected packages

- `pnpm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.1@nixos-26.05
  - 11.5.2@nixos-unstable
- `pnpm_8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_8+in%3Atitle+-%3E+in%3Atitle))
  - 8.15.9@nixos-26.05
  - 8.15.9@nixos-unstable
- `pnpm_9` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_9+in%3Atitle+-%3E+in%3Atitle))
  - 9.15.9@nixos-26.05
  - 9.15.9@nixos-unstable
- `pnpm_10` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10+in%3Atitle+-%3E+in%3Atitle))
  - 10.33.4@nixos-26.05
  - 10.34.0@nixos-unstable
- `pnpm_11` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_11+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.1@nixos-26.05
  - 11.5.2@nixos-unstable
Affected package maintainers: cc @gepbird, @Scrumplex

### Additional comment
```
Needs some backports and bumps for the 10.x branch
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535579
