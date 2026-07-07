From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpm: security issues < 10.34.4, < 11.7.0
Date: Tue, 07 Jul 2026 06:19:27 +0000
Message-ID: <539168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539168
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2080)

## [CVE-2026-59196](https://nvd.nist.gov/vuln/detail/CVE-2026-59196)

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

**pnpm: hoisted install imports lockfile alias outside node_modules**
pnpm is a package manager. Prior to 10.34.4 and 11.7.0, a crafted lockfile alias could be joined directly under a hoisted node_modules directory. Traversal aliases could escape that directory, while reserved aliases such as .bin or .pnpm could overwrite pnpm-owned layout.  This vulnerability is fixed in 10.34.4 and 11.7.0.

### References

- [https://github.com/pnpm/pnpm/security/advisories/GHSA-fr4h-3cph-29xv](https://github.com/pnpm/pnpm/security/advisories/GHSA-fr4h-3cph-29xv) (`x_refsource_CONFIRM`)

### Affected packages

- `pnpm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.2@nixos-26.05
  - 11.5.3@nixos-unstable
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
  - 11.5.2@nixos-26.05
  - 11.5.3@nixos-unstable
- `pnpm_10_29_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_29_2+in%3Atitle+-%3E+in%3Atitle))
  - 10.29.2@nixos-26.05
  - 10.29.2@nixos-unstable
Affected package maintainers: cc @Scrumplex, @gepbird

## [CVE-2026-59195](https://nvd.nist.gov/vuln/detail/CVE-2026-59195)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:N/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**pnpm: Path traversal in configDependencies env lockfile allows symlink creation outside node_modules/.pnpm-config**
pnpm is a package manager. Prior to 10.34.4 and 11.8.0, pnpm accepts package names from the env lockfile configDependencies section and uses those names directly when creating config dependency symlinks under node_modules/.pnpm-config. A malicious repository can commit a crafted pnpm-lock.yaml whose env-lockfile document contains a traversal-shaped config dependency name. During pnpm install, pnpm installs the config dependency and creates a symlink at a path derived from that name. This vulnerability is fixed in 10.34.4 and 11.8.0.

### References

- [https://github.com/pnpm/pnpm/security/advisories/GHSA-qrv3-253h-g69c](https://github.com/pnpm/pnpm/security/advisories/GHSA-qrv3-253h-g69c) (`x_refsource_CONFIRM`)

### Affected packages

- `pnpm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.2@nixos-26.05
  - 11.5.3@nixos-unstable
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
  - 11.5.2@nixos-26.05
  - 11.5.3@nixos-unstable
- `pnpm_10_29_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_29_2+in%3Atitle+-%3E+in%3Atitle))
  - 10.29.2@nixos-26.05
  - 10.29.2@nixos-unstable
Affected package maintainers: cc @Scrumplex, @gepbird

## [CVE-2026-59194](https://nvd.nist.gov/vuln/detail/CVE-2026-59194)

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

**pnpm: patch-remove could delete project-selected files outside the patches directory**
pnpm is a package manager. Prior to 10.34.4 and 11.7.0, a crafted patch entry could resolve outside the configured patches directory and cause pnpm patch-remove to delete an arbitrary reachable file. This vulnerability is fixed in 10.34.4 and 11.7.0.

### References

- [https://github.com/pnpm/pnpm/security/advisories/GHSA-72r4-9c5j-mj57](https://github.com/pnpm/pnpm/security/advisories/GHSA-72r4-9c5j-mj57) (`x_refsource_CONFIRM`)

### Affected packages

- `pnpm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm+in%3Atitle+-%3E+in%3Atitle))
  - 11.5.2@nixos-26.05
  - 11.5.3@nixos-unstable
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
  - 11.5.2@nixos-26.05
  - 11.5.3@nixos-unstable
- `pnpm_10_29_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_29_2+in%3Atitle+-%3E+in%3Atitle))
  - 10.29.2@nixos-26.05
  - 10.29.2@nixos-unstable
Affected package maintainers: cc @Scrumplex, @gepbird

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539168
