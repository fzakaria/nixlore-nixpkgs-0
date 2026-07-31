From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Action Pack: Possible arbitrary file read and remote code execution in Active Storage variant processing
Date: Fri, 31 Jul 2026 12:03:21 +0000
Message-ID: <547730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547730
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2324)

## [CVE-2026-66066](https://nvd.nist.gov/vuln/detail/CVE-2026-66066)

**9.5 CRITICAL** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:H/VI:H/VA:H/SC:H/SI:H/SA:H
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): High (H)
- Subsequent System Impact Availability (SA): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
- Modified Subsequent System Impact Integrity (MSI): High (H)
- Modified Subsequent System Impact Availability (MSA): High (H)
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

**Action Pack: Possible arbitrary file read and remote code execution in Active Storage variant processing**
Action Pack is a framework for handling and responding to web requests. In versions prior to 7.2.3.2, 8.0.5.1 and 8.1.3.1, Active Storage does not disable libvips operations marked unsafe for untrusted content, allowing a crafted upload to invoke such an operation. Consuming applications are affected when configured to use libvips and accept image uploads from untrusted users. An unauthenticated attacker may exploit this behavior to read arbitrary files accessible to the Rails process, including environment variables and application secrets. Exposure of credentials such as secret_key_base or external-service tokens may enable remote code execution or lateral movement. This issue has been fixed in versions 7.2.3.2, 8.0.5.1 and 8.1.3.1.

### References

- [https://github.com/rails/rails/security/advisories/GHSA-xr9x-r78c-5hrm](https://github.com/rails/rails/security/advisories/GHSA-xr9x-r78c-5hrm) (`x_refsource_CONFIRM`)
- [https://github.com/rails/rails/commit/1c01bb587206ee6eb0e1179c2cef96a6a47acb1e](https://github.com/rails/rails/commit/1c01bb587206ee6eb0e1179c2cef96a6a47acb1e) (`x_refsource_MISC`)
- [https://github.com/rails/rails/commit/349e7a5d5b4b715af1e416db824f3c078a7d59e5](https://github.com/rails/rails/commit/349e7a5d5b4b715af1e416db824f3c078a7d59e5) (`x_refsource_MISC`)
- [https://github.com/rails/rails/commit/d79b7f4aa17dec8ce4960fef05733c8c0c7ef49a](https://github.com/rails/rails/commit/d79b7f4aa17dec8ce4960fef05733c8c0c7ef49a) (`x_refsource_MISC`)
- [https://github.com/rails/rails/releases/tag/v7.2.3.2](https://github.com/rails/rails/releases/tag/v7.2.3.2) (`x_refsource_MISC`)
- [https://github.com/rails/rails/releases/tag/v8.0.5.1](https://github.com/rails/rails/releases/tag/v8.0.5.1) (`x_refsource_MISC`)
- [https://github.com/rails/rails/releases/tag/v8.1.3.1](https://github.com/rails/rails/releases/tag/v8.1.3.1) (`x_refsource_MISC`)
- [https://github.com/rubysec/ruby-advisory-db/blob/master/gems/activestorage/CVE-2026-66066.yml](https://github.com/rubysec/ruby-advisory-db/blob/master/gems/activestorage/CVE-2026-66066.yml) (`x_refsource_MISC`)
- [https://thehackernews.com/2026/07/critical-rails-flaw-could-let.html](https://thehackernews.com/2026/07/critical-rails-flaw-could-let.html) (`x_refsource_MISC`)
- http://www.openwall.com/lists/oss-security/2026/07/29/9

### Affected packages

- `rubyPackages.rails` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages.rails+in%3Atitle+-%3E+in%3Atitle))
  - 7.2.3@nixos-26.05
  - 7.2.3@nixos-unstable
- `rubyPackages_3_3.rails` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_3.rails+in%3Atitle+-%3E+in%3Atitle))
  - 7.2.3@nixos-26.05
  - 7.2.3@nixos-unstable
- `rubyPackages_3_4.rails` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_3_4.rails+in%3Atitle+-%3E+in%3Atitle))
  - 7.2.3@nixos-26.05
  - 7.2.3@nixos-unstable
- `rubyPackages_4_0.rails` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rubyPackages_4_0.rails+in%3Atitle+-%3E+in%3Atitle))
  - 7.2.3@nixos-26.05
  - 7.2.3@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547730
