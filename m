From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualenv: security issues < 21.14.9
Date: Thu, 22 Oct 2026 11:38:15 +0000
Message-ID: <577306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577306
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3119)

## [CVE-2026-113725](https://tracker.security.nixos.org/suggestions/by-id/57860) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113725))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**virtualenv bash activate runs commands from an environment name with a backslash before $**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.7, the bash activate script escapes the environment name for only one of the two passes bash makes over PS1, so a backslash in the name undoes the escaping and a name containing \$(...) runs as commands in the user's shell each time bash draws the prompt. This issue is fixed in version 21.14.7.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-vxj4-q4g9-crj7](https://github.com/pypa/virtualenv/security/advisories/GHSA-vxj4-q4g9-crj7) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/commit/c3104e02474b652832a9bbaae79f6e1696296932](https://github.com/pypa/virtualenv/commit/c3104e02474b652832a9bbaae79f6e1696296932) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.7](https://github.com/pypa/virtualenv/releases/tag/21.14.7) (`x_refsource_MISC`)

## [CVE-2026-113724](https://tracker.security.nixos.org/suggestions/by-id/58658) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113724))

**4.5 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**virtualenv: Deletion recovery can change a symlink target's mode**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, the safe_delete() deletion error handler responds to a failed removal by reading mode bits with os.lstat(path) and applying owner-write permission with os.chmod(path, ...), which follows a symlink. A planted link inside a read-only directory can therefore cause a victim-owned target outside the destination that is initially not writable by the invoking user to become broadly writable before the retry fails, provided that user owns the target and can change its mode. Another account can use the widened mode only if it can traverse the target's parent directories; root does not reach the demonstrated failure path, and the operation does not itself read the target. This issue is fixed in version 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-43mp-35q3-x3fq](https://github.com/pypa/virtualenv/security/advisories/GHSA-43mp-35q3-x3fq) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3427](https://github.com/pypa/virtualenv/pull/3427) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/2bfdc0230d1b2685fedfcfe66c835b9a2ec7c440](https://github.com/pypa/virtualenv/commit/2bfdc0230d1b2685fedfcfe66c835b9a2ec7c440) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113713](https://tracker.security.nixos.org/suggestions/by-id/58776) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113713))

**4.4 MEDIUM** | CVSS:4.0/AV:L/AC:H/AT:P/PR:L/UI:P/VC:L/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**virtualenv: Temporary app-data can leave dangling seed package links**
virtualenv is a tool for creating isolated virtual python environments. From 21.14.8 until 21.14.10, the app-data seeder can leave an environment linked to temporary package files that virtualenv deletes when creation finishes. The environment-variable and configuration-file forms of symlink_app_data can enable this state even though the command-line flag is disabled for temporary app-data. The resulting environment depends on a cache pathname that its owner no longer controls. This issue is fixed in version 21.14.10.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-4f8h-vr72-p32c](https://github.com/pypa/virtualenv/security/advisories/GHSA-4f8h-vr72-p32c) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3437](https://github.com/pypa/virtualenv/pull/3437) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/b81995c3feab9e1edb453c75ffc6616e1a77335e](https://github.com/pypa/virtualenv/commit/b81995c3feab9e1edb453c75ffc6616e1a77335e) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.10](https://github.com/pypa/virtualenv/releases/tag/21.14.10) (`x_refsource_MISC`)

## [CVE-2026-102938](https://tracker.security.nixos.org/suggestions/by-id/46393) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102938))

**5.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:P/PR:N/UI:P/VC:L/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**virtualenv writes prompt values into pyvenv.cfg without sanitizing line boundaries, allowing configuration injection**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.7.11, PyEnvCfg.write() writes prompt values verbatim to the line-oriented pyvenv.cfg format while PyEnvCfg._read_values() parses the file with str.splitlines() and accepts the last value for duplicate keys. An attacker who influences --prompt, VIRTUALENV_PROMPT, or configuration input can insert a recognized line boundary and additional keys, including home, causing consumers to use an attacker-selected base interpreter or corrupted environment metadata. The security impact requires prompt input from outside the operator's trust boundary; directly supplied prompt content primarily corrupts the operator's own environment. This issue is fixed in version 21.7.11.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-9h9j-4vrj-gf7g](https://github.com/pypa/virtualenv/security/advisories/GHSA-9h9j-4vrj-gf7g) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3247](https://github.com/pypa/virtualenv/pull/3247) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/a30f995461043acb6cacbf3a890951563ccf7140](https://github.com/pypa/virtualenv/commit/a30f995461043acb6cacbf3a890951563ccf7140) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.7.11](https://github.com/pypa/virtualenv/releases/tag/21.7.11) (`x_refsource_MISC`)

## [CVE-2026-113720](https://tracker.security.nixos.org/suggestions/by-id/57631) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113720))

**4.4 MEDIUM** | CVSS:4.0/AV:L/AC:H/AT:P/PR:L/UI:P/VC:L/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**virtualenv: Seeded files retain permissions from an older cache**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, the app-data copy seeder uses shutil.copy() to copy cached package files into later environments, causing cached source modes to override the current run's umask. A cache populated under a permissive umask can therefore produce files writable by another local account in a later traversable environment, allowing package code such as pip/__init__.py to be modified and executed by the environment owner. The attacker cannot force the earlier umask, and a private destination parent prevents access. This issue is fixed in version 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-fc2g-4w5p-6whm](https://github.com/pypa/virtualenv/security/advisories/GHSA-fc2g-4w5p-6whm) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3425](https://github.com/pypa/virtualenv/pull/3425) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/35f0b33562790176dd186d0a3c517af3acc7a0e1](https://github.com/pypa/virtualenv/commit/35f0b33562790176dd186d0a3c517af3acc7a0e1) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113717](https://tracker.security.nixos.org/suggestions/by-id/57675) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113717))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**virtualenv: Pip seeding with download omits wheel digest verification**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, PipInvoke.get_pip_install_cmd() handles --seeder pip --download by calling get_wheel(download=False) and then allowing pip to consult the configured index, bypassing virtualenv's download_wheel() and verify_wheel_digest() path. When virtualenv's default-index PyPI digest comparison remains enabled, an index candidate matching the bundled package and version can therefore be selected without comparison to PyPI SHA-256 metadata. Explicit custom-index settings already opt out of that comparison and remain outside this verification-bypass claim; the demonstrated configuration used a non-PyPI index while leaving the index environment variables unset so the comparison policy remained active. This condition does not independently defeat TLS or establish control of the index response. This issue is fixed in version 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-cx28-75q4-x26q](https://github.com/pypa/virtualenv/security/advisories/GHSA-cx28-75q4-x26q) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3430](https://github.com/pypa/virtualenv/pull/3430) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/7babec66e043e1cc8bc66869a063653898719d96](https://github.com/pypa/virtualenv/commit/7babec66e043e1cc8bc66869a063653898719d96) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113723](https://tracker.security.nixos.org/suggestions/by-id/58497) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113723))

**7.1 HIGH** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:A/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**virtualenv: Bash prompt values can change meaning under older compatibility modes**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, caller-supplied prompt text can become executable syntax in the bash activation prompt. An attacker must influence the value passed to virtualenv, and a user must subsequently activate the environment and draw the prompt. This vulnerability is fixed in 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-6w3r-xr62-4xcp](https://github.com/pypa/virtualenv/security/advisories/GHSA-6w3r-xr62-4xcp) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3418](https://github.com/pypa/virtualenv/pull/3418) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/5f48d711731311428aebfae61d46957762155b22](https://github.com/pypa/virtualenv/commit/5f48d711731311428aebfae61d46957762155b22) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113714](https://tracker.security.nixos.org/suggestions/by-id/58650) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113714))

**2.3 LOW** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:P/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**virtualenv: Downloaded wheel selection and caching precede verification**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, download_wheel() writes package-index downloads directly into the reusable wheel/house cache before selecting a verification target from pip's textual Saved output. With default-index digest comparison enabled, a controlled package index can inject a misleading Saved line through a discarded link's data-requires-python attribute; this forged-line variant also requires knowledge of an absolute path to the genuine bundled wheel. The wrong path can then be hashed, while a digest mismatch leaves the rejected archive in the cache for later selection without verification. A separate rejected-cache-file variant requires control over downloaded data or archive selection but not the forged-line prerequisites. Explicit custom-index exceptions are outside the promised PyPI comparison, and the issue does not independently bypass TLS or establish control of default PyPI. This issue is fixed in version 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-494p-63j8-28p3](https://github.com/pypa/virtualenv/security/advisories/GHSA-494p-63j8-28p3) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3430](https://github.com/pypa/virtualenv/pull/3430) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/7babec66e043e1cc8bc66869a063653898719d96](https://github.com/pypa/virtualenv/commit/7babec66e043e1cc8bc66869a063653898719d96) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113722](https://tracker.security.nixos.org/suggestions/by-id/58814) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113722))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**virtualenv: Generated POSIX console launchers interpret destination paths as shell syntax**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, virtualenv's ScriptMakerCustom and pip pass an incompletely quoted interpreter path to distlib ScriptMaker when generating POSIX console scripts. When the path contains a space or produces a shebang longer than 127 bytes, distlib emits a /bin/sh wrapper whose double-quoted interpreter path still expands command substitutions and backticks. An attacker who influences the environment destination can therefore execute commands with the user's privileges when the user later runs a generated launcher; environment creation and activation do not trigger the command. Existing launchers are not repaired by upgrading virtualenv alone and must be regenerated, while a later independent pip installation or upgrade can reintroduce an affected launcher because pip's vendored distlib is unchanged. The virtualenv fix is released in version 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-c978-59m8-c77v](https://github.com/pypa/virtualenv/security/advisories/GHSA-c978-59m8-c77v) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3417](https://github.com/pypa/virtualenv/pull/3417) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/2519941bed33ee0d3ac99277f67913e439e476a9](https://github.com/pypa/virtualenv/commit/2519941bed33ee0d3ac99277f67913e439e476a9) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113776](https://tracker.security.nixos.org/suggestions/by-id/59358) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113776))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**virtualenv activation scripts run code from a path that contains a placeholder name**
virtualenv is a tool for creating isolated virtual python environments. From 20.26.6 until 21.14.2, ViaTemplateActivator.instantiate_template() replaces placeholders one key at a time across the complete activation template, so trigger names such as __VIRTUAL_NAME__, __VIRTUAL_ENV__, or __VIRTUAL_PROMPT__ inside an already substituted and quoted environment path or prompt can be replaced during a later pass. The later value's quoting can close the earlier literal and execute the remaining path when a user activates the environment through bash, fish, xonsh, or activate_this.py. The distinct csh prompt-display token __VIRTUAL_PROMPT_DISPLAY_TCSH__ can instead break the generated script without establishing command execution. The attacker must influence the destination path or --prompt, and a value without a relevant placeholder name does not trigger this mechanism. This issue is fixed in version 21.14.2.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-8rjx-v5ww-45pp](https://github.com/pypa/virtualenv/security/advisories/GHSA-8rjx-v5ww-45pp) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/commit/602b26623a724827ff171bf11fef4ad186d01f74](https://github.com/pypa/virtualenv/commit/602b26623a724827ff171bf11fef4ad186d01f74) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.2](https://github.com/pypa/virtualenv/releases/tag/21.14.2) (`x_refsource_MISC`)

## [CVE-2026-113726](https://tracker.security.nixos.org/suggestions/by-id/59297) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113726))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**virtualenv activate runs commands from the environment name in zsh with PROMPT_SUBST**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.13.0, the bash activate script that zsh also sources leaves the environment name unescaped; from 21.13.0 until 21.14.4, it escapes backslashes, dollar signs, and backticks only when BASH_VERSION is set, so zsh receives the raw value. The script assigns that value to PS1. In zsh with PROMPT_SUBST, an attacker-influenced environment directory, --prompt, or VIRTUALENV_PROMPT value containing command, parameter, or arithmetic expansion syntax can therefore execute commands in the user's shell each time the prompt is drawn. A percent sign is separately interpreted as a zsh prompt escape but does not by itself execute commands. Plain zsh with PROMPT_SUBST disabled and bash are not affected by this mechanism. This issue is fixed in version 21.14.4.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-5vjq-rrrf-7h2q](https://github.com/pypa/virtualenv/security/advisories/GHSA-5vjq-rrrf-7h2q) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/commit/5b915367da82bd024b2a0d28d2f98007034b4aa2](https://github.com/pypa/virtualenv/commit/5b915367da82bd024b2a0d28d2f98007034b4aa2) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.4](https://github.com/pypa/virtualenv/releases/tag/21.14.4) (`x_refsource_MISC`)

## [CVE-2026-113715](https://tracker.security.nixos.org/suggestions/by-id/57591) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113715))

**2.0 LOW** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:P/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**virtualenv: Venv configuration readback can reinterpret path boundaries**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, the stdlib venv creator reads generated pyvenv.cfg with str.splitlines() and merges parsed keys over virtualenv's selected configuration. An untrusted caller who influences the destination pathname can include a line-boundary character such as U+2028 to inject keys including home and include-system-site-packages, causing path data to change configuration structure before final output. Setting include-system-site-packages to true weakens environment isolation, while an altered home can change which standard-library files the interpreter loads if the attacker also controls that location. The builtin creator does not use this readback path. This issue is fixed in version 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-qmx5-4p3x-wvqf](https://github.com/pypa/virtualenv/security/advisories/GHSA-qmx5-4p3x-wvqf) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3426](https://github.com/pypa/virtualenv/pull/3426) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/b0008a58885ded9227faf8f910c6c402712c750a](https://github.com/pypa/virtualenv/commit/b0008a58885ded9227faf8f910c6c402712c750a) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113719](https://tracker.security.nixos.org/suggestions/by-id/58114) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113719))

**4.5 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**virtualenv: Seed replacement does not contain metadata deletion paths**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, PipInstall._uninstall_previous_version() accepts existing seed-package metadata and _uninstall_dist() joins entries from top_level.txt and RECORD to site-packages without checking containment. When a reused destination contains distribution metadata influenced by another account, relative traversal, absolute entries, or linked parents can cause app-data reseeding to delete files outside the environment or the environment root with the invoking user's permissions, provided that user has deletion rights over the named paths. The deletion occurs during environment creation before any later use of the environment. Fresh environments without existing package metadata and creation with --clear do not enter this cleanup path. This issue is fixed in version 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-hhxq-47xx-j5xx](https://github.com/pypa/virtualenv/security/advisories/GHSA-hhxq-47xx-j5xx) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3428](https://github.com/pypa/virtualenv/pull/3428) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/e3cea6fa10a50fa29cf1fdddd772458fba076d5f](https://github.com/pypa/virtualenv/commit/e3cea6fa10a50fa29cf1fdddd772458fba076d5f) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113721](https://tracker.security.nixos.org/suggestions/by-id/58179) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113721))

**4.5 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**virtualenv: Generated files can follow existing destination links**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, ViaTemplateActivator._generate() removes an existing output only when Path.exists() is true, allowing a dangling symlink to survive and redirect generated activation content, while PyEnvCfg.write() opens pyvenv.cfg without first replacing an existing symbolic or hard link. Another local account that prepares final entries inside the destination can therefore cause environment creation to create or overwrite files outside the requested tree with constrained virtualenv-generated content and the invoking user's permissions. The destination parent must remain controlled by the environment owner during creation; concurrent parent-directory replacement is a separate concern. This issue is fixed in version 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-558c-9hv2-4prj](https://github.com/pypa/virtualenv/security/advisories/GHSA-558c-9hv2-4prj) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3431](https://github.com/pypa/virtualenv/pull/3431) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/d25f28699eefb1fc34a251e5adf2b5de844c36cd](https://github.com/pypa/virtualenv/commit/d25f28699eefb1fc34a251e5adf2b5de844c36cd) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113718](https://tracker.security.nixos.org/suggestions/by-id/58519) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113718))

**7.1 HIGH** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:A/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Active (A)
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

**virtualenv: Xonsh activation literals depend on the script decoding codec**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, POSIX xonsh activation quote() uses repr() to write printable non-ASCII prompt or destination data into UTF-8 activate.xsh, while xonsh can read that script using $XONSH_ENCODING. Under a legacy multibyte codec such as GBK or Big5, a UTF-8 trail byte can consume the backslash before an adjacent quote, allowing the literal to close and attacker-influenced statements to execute when the user sources the generated script. This issue is fixed in version 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-394h-qwmc-48pf](https://github.com/pypa/virtualenv/security/advisories/GHSA-394h-qwmc-48pf) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3432](https://github.com/pypa/virtualenv/pull/3432) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/e5fc2e6e189a877ff559af288919e3525d13e5e0](https://github.com/pypa/virtualenv/commit/e5fc2e6e189a877ff559af288919e3525d13e5e0) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113716](https://tracker.security.nixos.org/suggestions/by-id/58728) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113716))

**4.5 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**virtualenv: Builtin creation follows linked environment directories**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.9, the builtin creator calls ensure_dir() for executable, library, and package directories, and ensure_dir() accepts an existing symlink to a directory because exists() follows it. Interpreter creation, seed installation, and activation generation then write through the linked parent outside the requested destination when another local account prepared the tree and the invoking user can access the target. The --clear option removes the planted tree first, while ordinary creation reaches it; arbitrary attacker-selected output bytes are not established. This issue is fixed in version 21.14.9.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-cw65-gx24-rc82](https://github.com/pypa/virtualenv/security/advisories/GHSA-cw65-gx24-rc82) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/pull/3429](https://github.com/pypa/virtualenv/pull/3429) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/commit/554d9f9d4f7758f5cf53f993031e29787f1f74c5](https://github.com/pypa/virtualenv/commit/554d9f9d4f7758f5cf53f993031e29787f1f74c5) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.9](https://github.com/pypa/virtualenv/releases/tag/21.14.9) (`x_refsource_MISC`)

## [CVE-2026-113732](https://tracker.security.nixos.org/suggestions/by-id/59106) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-113732))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**virtualenv activate.fish runs commands from a path or prompt with a backslash before a quote**
virtualenv is a tool for creating isolated virtual python environments. Prior to 21.14.2, FishActivator inherits ViaTemplateActivator.quote(), which uses POSIX shlex.quote() even though fish interprets backslashes and single quotes differently. An attacker-influenced environment path, --prompt, or VIRTUALENV_PROMPT value containing a backslash before a quote can therefore terminate the generated fish literal and execute command substitution when the user sources activate.fish. This issue is fixed in version 21.14.2.

### References

- [https://github.com/pypa/virtualenv/security/advisories/GHSA-c947-3pg5-gm8q](https://github.com/pypa/virtualenv/security/advisories/GHSA-c947-3pg5-gm8q) (`x_refsource_CONFIRM`)
- [https://github.com/pypa/virtualenv/commit/3bddeaf8d02c3ee7f576503efb082f8f494cfcab](https://github.com/pypa/virtualenv/commit/3bddeaf8d02c3ee7f576503efb082f8f494cfcab) (`x_refsource_MISC`)
- [https://github.com/pypa/virtualenv/releases/tag/21.14.2](https://github.com/pypa/virtualenv/releases/tag/21.14.2) (`x_refsource_MISC`)

## Affected packages

- `virtualenv` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+virtualenv+in%3Atitle+-%3E+in%3Atitle))
  - 21.6.1@master
  - 20.33.1@release-25.11
  - 20.36.1@release-26.05
- `python313Packages.virtualenv` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.virtualenv+in%3Atitle+-%3E+in%3Atitle))
  - 21.6.1@master
  - 20.33.1@release-25.11
  - 20.36.1@release-26.05
- `python314Packages.virtualenv` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.virtualenv+in%3Atitle+-%3E+in%3Atitle))
  - 21.6.1@master
  - 20.36.1@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577306
