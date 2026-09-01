From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pnpm: Virtual store linker path traversal via unvalidated depPath name in lockfileToDepGraph
Date: Tue, 01 Sep 2026 14:01:35 +0000
Message-ID: <558807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558807
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2458)

## [CVE-2026-82392](https://nvd.nist.gov/vuln/detail/CVE-2026-82392)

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

**pnpm: Virtual store linker path traversal via unvalidated depPath name in lockfileToDepGraph**
pnpm is a package manager. Prior to 10.34.5 and from 11.0.0 until 11.11.0, pnpm parses the package name from attacker-controlled pnpm-lock.yaml packages keys with dp.parse(depPath).name and uses it without validation in deps/graph-builder/src/lockfileToDepGraph.ts and pnpm11/deps/graph-builder/src/lockfileToDepGraph.ts. The name reaches path.join(modules, pkgName), storeController.importPackage, and pnpm11/lockfile/to-pnp/src/index.ts, allowing package contents to be written outside node_modules when a user runs pnpm install. When dangerouslyAllowAllBuilds or a matching allowBuilds entry permits lifecycle scripts, the escaped package can execute code with the user's privileges. This issue is fixed in versions 10.34.5 and 11.11.0.

### References

- [https://github.com/pnpm/pnpm/security/advisories/GHSA-c59q-g84q-2gj5](https://github.com/pnpm/pnpm/security/advisories/GHSA-c59q-g84q-2gj5) (`x_refsource_CONFIRM`)
- [https://github.com/pnpm/pnpm/pull/12872](https://github.com/pnpm/pnpm/pull/12872) (`x_refsource_MISC`)
- [https://github.com/pnpm/pnpm/pull/12890](https://github.com/pnpm/pnpm/pull/12890) (`x_refsource_MISC`)
- [https://github.com/pnpm/pnpm/commit/51300fd41c5e4c8f47635108e373cc3d1f324fa7](https://github.com/pnpm/pnpm/commit/51300fd41c5e4c8f47635108e373cc3d1f324fa7) (`x_refsource_MISC`)
- [https://github.com/pnpm/pnpm/commit/78e29fe5583a1e5d69ea05e414eff310f78d5ed9](https://github.com/pnpm/pnpm/commit/78e29fe5583a1e5d69ea05e414eff310f78d5ed9) (`x_refsource_MISC`)
- [https://github.com/pnpm/pnpm/releases/tag/v10.34.5](https://github.com/pnpm/pnpm/releases/tag/v10.34.5) (`x_refsource_MISC`)
- [https://github.com/pnpm/pnpm/releases/tag/v11.11.0](https://github.com/pnpm/pnpm/releases/tag/v11.11.0) (`x_refsource_MISC`)

### Affected packages

- `pnpm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm+in%3Atitle+-%3E+in%3Atitle))
  - 11.9.0@nixos-26.05
  - 11.9.0@nixos-unstable
- `pnpm_8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_8+in%3Atitle+-%3E+in%3Atitle))
  - 8.15.9@nixos-26.05
  - 8.15.9@nixos-unstable
- `pnpm_9` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_9+in%3Atitle+-%3E+in%3Atitle))
  - 9.15.9@nixos-26.05
  - 9.15.9@nixos-unstable
- `pnpm_10` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10+in%3Atitle+-%3E+in%3Atitle))
  - 10.34.0@nixos-26.05
  - 10.34.4@nixos-unstable
- `pnpm_11` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_11+in%3Atitle+-%3E+in%3Atitle))
  - 11.9.0@nixos-26.05
  - 11.9.0@nixos-unstable
- `pnpm_10_29_2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_29_2+in%3Atitle+-%3E+in%3Atitle))
  - 10.29.2@nixos-26.05
  - 10.29.2@nixos-unstable
- `pnpm_10_34_0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pnpm_10_34_0+in%3Atitle+-%3E+in%3Atitle))
  - 10.34.0@nixos-unstable
Affected package maintainers: cc @Scrumplex, @gepbird

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558807
