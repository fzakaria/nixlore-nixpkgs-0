From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Composer: Perforce source URL permits P4PORT `rsh:` command execution
Date: Wed, 02 Sep 2026 09:46:04 +0000
Message-ID: <559066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559066
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2469)

## [CVE-2026-84361](https://nvd.nist.gov/vuln/detail/CVE-2026-84361)

**7.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**Composer: Perforce source URL permits P4PORT `rsh:` command execution**
Composer is a dependency Manager for the PHP language. From 1.0 until 2.2.30 and 2.10.3, a malicious dependency package from a custom Composer repository or an untrusted composer.lock file could set source.type to perforce and source.url to an rsh: or jsh: P4PORT value. When the Perforce p4 client was installed and Composer installed the package from source through composer install or composer update, including --prefer-source, Composer\Util\Perforce passed the address to p4 without validation, causing p4 to run a local command with the privileges of the user or CI account. Packagist.org does not permit Perforce source metadata. This issue is fixed in versions 2.2.30 and 2.10.3.

### References

- [https://github.com/composer/composer/security/advisories/GHSA-rvx4-ffvw-m9q3](https://github.com/composer/composer/security/advisories/GHSA-rvx4-ffvw-m9q3) (`x_refsource_CONFIRM`)
- [https://github.com/composer/composer/commit/0aac50528e83ed635cf788333635897469440220](https://github.com/composer/composer/commit/0aac50528e83ed635cf788333635897469440220) (`x_refsource_MISC`)
- [https://github.com/composer/composer/commit/199ad81a9cc6a2a5164ad79a8da26b2e19e521af](https://github.com/composer/composer/commit/199ad81a9cc6a2a5164ad79a8da26b2e19e521af) (`x_refsource_MISC`)
- [https://github.com/composer/composer/releases/tag/2.10.3](https://github.com/composer/composer/releases/tag/2.10.3) (`x_refsource_MISC`)
- [https://github.com/composer/composer/releases/tag/2.2.30](https://github.com/composer/composer/releases/tag/2.2.30) (`x_refsource_MISC`)

### Affected packages

- `phpPackages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+phpPackages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.10.1@nixos-26.05
  - 2.10.1@nixos-unstable
- `php82Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php82Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.10.1@nixos-26.05
  - 2.10.1@nixos-unstable
- `php83Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php83Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.10.1@nixos-26.05
  - 2.10.1@nixos-unstable
- `php84Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php84Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.10.1@nixos-26.05
  - 2.10.1@nixos-unstable
- `php85Packages.composer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+php85Packages.composer+in%3Atitle+-%3E+in%3Atitle))
  - 2.10.1@nixos-26.05
  - 2.10.1@nixos-unstable
Affected package maintainers: cc @aanderse, @talyz, @Ma27, @piotrkwiecinski

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559066
