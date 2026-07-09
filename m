From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phpPackages.composer: security issues < 2.10.2
Date: Thu, 09 Jul 2026 08:56:14 +0000
Message-ID: <539869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539869
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2099)

## [CVE-2026-59947](https://nvd.nist.gov/vuln/detail/CVE-2026-59947)

**4.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Composer: URL-embedded HTTP-Basic username leaks to verbose logs (GitHub PAT exposure)**
Composer is a dependency Manager for the PHP language. Prior to 2.2.29 and 2.10.2, when Composer is run with -vvv debug verbosity, it could print a credential embedded in the username slot of a repository or package URL, such as a GitHub Personal Access Token in https://TOKEN@host/, to debug output because AuthHelper, Url::sanitize, and ProcessExecutor did not sanitize username-only URL credentials. This issue is fixed in versions 2.2.29 and 2.10.2.

### References

- [https://github.com/composer/composer/security/advisories/GHSA-g6xq-892h-64w3](https://github.com/composer/composer/security/advisories/GHSA-g6xq-892h-64w3) (`x_refsource_CONFIRM`)
- [https://github.com/composer/composer/commit/6bd66874ae523ecb69aca5964487a0cdfda03ef8](https://github.com/composer/composer/commit/6bd66874ae523ecb69aca5964487a0cdfda03ef8) (`x_refsource_MISC`)
- [https://github.com/composer/composer/commit/8887ad76fbd830cb1861a2b1fd8ead78ed1fa1ec](https://github.com/composer/composer/commit/8887ad76fbd830cb1861a2b1fd8ead78ed1fa1ec) (`x_refsource_MISC`)
- [https://github.com/composer/composer/releases/tag/2.10.2](https://github.com/composer/composer/releases/tag/2.10.2) (`x_refsource_MISC`)
- [https://github.com/composer/composer/releases/tag/2.2.29](https://github.com/composer/composer/releases/tag/2.2.29) (`x_refsource_MISC`)

### Affected packages

- `phpPackages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+phpPackages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php82Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php82Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php83Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php83Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php84Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php84Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php85Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php85Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
Affected package maintainers: cc @talyz, @Ma27, @piotrkwiecinski, @aanderse

## [CVE-2026-59948](https://nvd.nist.gov/vuln/detail/CVE-2026-59948)

**7.0 HIGH** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Composer: Arbitrary file write outside vendor via malicious transitive package name**
Composer is a dependency Manager for the PHP language. Prior to 2.2.29 and 2.10.2, a maliciously crafted package from an untrusted repository other than Packagist.org or Private Packagist can cause Composer to write attacker-controlled files outside the vendor directory and outside the project during install or update by using an invalid package name that is not correctly validated before dependency-resolution results are written or installed. This issue is fixed in versions 2.2.29 and 2.10.2.

### References

- [https://github.com/composer/composer/security/advisories/GHSA-499r-g7pc-vmp9](https://github.com/composer/composer/security/advisories/GHSA-499r-g7pc-vmp9) (`x_refsource_CONFIRM`)
- [https://github.com/composer/composer/commit/502c6c4f699802d9cf464728b3e8a95674f919a0](https://github.com/composer/composer/commit/502c6c4f699802d9cf464728b3e8a95674f919a0) (`x_refsource_MISC`)
- [https://github.com/composer/composer/commit/c50b1efd13ebd73f6dca19b31424c5a02bf93cc1](https://github.com/composer/composer/commit/c50b1efd13ebd73f6dca19b31424c5a02bf93cc1) (`x_refsource_MISC`)
- [https://github.com/composer/composer/releases/tag/2.10.2](https://github.com/composer/composer/releases/tag/2.10.2) (`x_refsource_MISC`)
- [https://github.com/composer/composer/releases/tag/2.2.29](https://github.com/composer/composer/releases/tag/2.2.29) (`x_refsource_MISC`)

### Affected packages

- `phpPackages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+phpPackages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php82Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php82Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php83Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php83Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php84Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php84Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php85Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php85Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
Affected package maintainers: cc @talyz, @Ma27, @piotrkwiecinski, @aanderse

## [CVE-2026-59946](https://nvd.nist.gov/vuln/detail/CVE-2026-59946)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Composer: Path traversal in package bin field lets dependencies chmod arbitrary host files**
Composer is a dependency Manager for the PHP language. Prior to 2.2.29 and 2.10.2, a Composer package bin entry containing .. path segments can resolve outside the package install directory and cause Composer's binary installation flow to chmod an existing host file to a world-readable and world-executable mode during composer install, update, or require. This issue is fixed in versions 2.2.29 and 2.10.2.

### References

- [https://github.com/composer/composer/security/advisories/GHSA-gjfg-22fp-rrxx](https://github.com/composer/composer/security/advisories/GHSA-gjfg-22fp-rrxx) (`x_refsource_CONFIRM`)
- [https://github.com/composer/composer/commit/502c6c4f699802d9cf464728b3e8a95674f919a0](https://github.com/composer/composer/commit/502c6c4f699802d9cf464728b3e8a95674f919a0) (`x_refsource_MISC`)
- [https://github.com/composer/composer/commit/c50b1efd13ebd73f6dca19b31424c5a02bf93cc1](https://github.com/composer/composer/commit/c50b1efd13ebd73f6dca19b31424c5a02bf93cc1) (`x_refsource_MISC`)
- [https://github.com/composer/composer/releases/tag/2.10.2](https://github.com/composer/composer/releases/tag/2.10.2) (`x_refsource_MISC`)
- [https://github.com/composer/composer/releases/tag/2.2.29](https://github.com/composer/composer/releases/tag/2.2.29) (`x_refsource_MISC`)

### Affected packages

- `phpPackages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+phpPackages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php82Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php82Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php83Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php83Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php84Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php84Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
- `php85Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php85Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.9.8@nixos-26.05
  - 2.10.1@nixos-unstable
Affected package maintainers: cc @talyz, @Ma27, @piotrkwiecinski, @aanderse

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539869
