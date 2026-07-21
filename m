From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jadx: security issues < 1.5.6
Date: Tue, 21 Jul 2026 11:18:09 +0000
Message-ID: <544153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544153
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2199)

## [CVE-2026-54684](https://nvd.nist.gov/vuln/detail/CVE-2026-54684)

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

**jadx: XAPK archive entries with absolute paths can plant drop-in plugins and achieve code execution on the next jadx run**
jadx is a Dex to Java decompiler. From 1.5.2 to 1.5.5, a malicious .xapk file can cause jadx to write attacker-controlled archive entry contents outside the intended XAPK plugin temporary unpack directory because XApkLoader resolves each entry name directly with tmpDir.resolve(fileName) after a CWD-based ZIP security check. When jadx is launched from a directory that is an ancestor of the config directory, the arbitrary write can plant a JAR in plugins/dropins, and the next jadx run loads the JAR with URLClassLoader and ServiceLoader, executing attacker-controlled plugin code. This issue is fixed in version 1.5.6.

### References

- [https://github.com/skylot/jadx/security/advisories/GHSA-gpvc-ccw7-744v](https://github.com/skylot/jadx/security/advisories/GHSA-gpvc-ccw7-744v) (`x_refsource_CONFIRM`)
- [https://github.com/skylot/jadx/commit/a74bb07d6eebaf4da5c2b2cbc4d3c0c3cb7517cb](https://github.com/skylot/jadx/commit/a74bb07d6eebaf4da5c2b2cbc4d3c0c3cb7517cb) (`x_refsource_MISC`)
- [https://github.com/skylot/jadx/releases/tag/v1.5.6](https://github.com/skylot/jadx/releases/tag/v1.5.6) (`x_refsource_MISC`)

### Affected packages

- `jadx` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jadx+in%3Atitle+-%3E+in%3Atitle))
  - 1.5.5@nixos-26.05
  - 1.5.5@nixos-unstable
Affected package maintainers: cc @emilytrau, @Misaka13514

## [CVE-2026-42447](https://nvd.nist.gov/vuln/detail/CVE-2026-42447)

**3.6 LOW** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:C/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**jadx: HTML Injection in Summary panel**
jadx is a Dex to Java decompiler. Prior to 1.5.6, jadx-gui is affected by an HTML injection vulnerability in the Summary tab because SummaryNode.java appends arches and perArchCount values derived from .so file path components inside an APK into an HTML panel without escaping. A malicious APK with an HTML URL-encoded ZIP entry name can force rendering of arbitrary HTML, perform out-of-band requests, disclose the victim IP address, or interact with locally exposed applications. This issue is fixed in version 1.5.6.

### References

- [https://github.com/skylot/jadx/security/advisories/GHSA-jwv3-q635-w9m4](https://github.com/skylot/jadx/security/advisories/GHSA-jwv3-q635-w9m4) (`x_refsource_CONFIRM`)
- [https://github.com/skylot/jadx/commit/7713655feeb8e1c4b80797e8fc0e8eb1550b65ef](https://github.com/skylot/jadx/commit/7713655feeb8e1c4b80797e8fc0e8eb1550b65ef) (`x_refsource_MISC`)
- [https://github.com/skylot/jadx/releases/tag/v1.5.6](https://github.com/skylot/jadx/releases/tag/v1.5.6) (`x_refsource_MISC`)

### Affected packages

- `jadx` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jadx+in%3Atitle+-%3E+in%3Atitle))
  - 1.5.5@nixos-26.05
  - 1.5.5@nixos-unstable
Affected package maintainers: cc @emilytrau, @Misaka13514

## [CVE-2026-42049](https://nvd.nist.gov/vuln/detail/CVE-2026-42049)

**8.4 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:A/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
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

**jadx: RCE Via Groovy Code Injection in Gradle Export**
jadx is a Dex to Java decompiler. Prior to 1.5.6, jadx inserts the android:versionName value from an AndroidManifest into the generated app/build.gradle Groovy template without proper sanitization when exporting a decompiled APK as an Android Gradle project. A malicious APK can break out of the string context so that opening or building the exported Gradle project executes attacker-controlled Groovy code on the victim machine. This issue is fixed in version 1.5.6.

### References

- [https://github.com/skylot/jadx/security/advisories/GHSA-w6f5-h4x4-rfpj](https://github.com/skylot/jadx/security/advisories/GHSA-w6f5-h4x4-rfpj) (`x_refsource_CONFIRM`)
- [https://github.com/skylot/jadx/commit/5a6e660b4663d998d52c7dc4511299f3368ef611](https://github.com/skylot/jadx/commit/5a6e660b4663d998d52c7dc4511299f3368ef611) (`x_refsource_MISC`)
- [https://github.com/skylot/jadx/releases/tag/v1.5.6](https://github.com/skylot/jadx/releases/tag/v1.5.6) (`x_refsource_MISC`)

### Affected packages

- `jadx` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+jadx+in%3Atitle+-%3E+in%3Atitle))
  - 1.5.5@nixos-26.05
  - 1.5.5@nixos-unstable
Affected package maintainers: cc @emilytrau, @Misaka13514

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544153
