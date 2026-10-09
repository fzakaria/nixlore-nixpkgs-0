From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.banks: securty issues < 2.5.1 (needs something for stable)
Date: Fri, 09 Oct 2026 13:38:47 +0000
Message-ID: <572128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572128
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2935)

## [CVE-2026-107716](https://tracker.security.nixos.org/suggestions/by-id/50321) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107716))

**7.3 HIGH** | CVSS:4.0/AV:L/AC:L/AT:P/PR:L/UI:N/VC:H/VI:H/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**Banks: Symlink traversal and arbitrary file disclosure/overwrite in DirectoryPromptRegistry**
Banks generates meaningful LLM prompts using a simple template language. Prior to 2.5.1, Banks DirectoryPromptRegistry does not reject symbolic links for index.json or discovered and existing .jinja prompt files. In an application where untrusted users can influence a prompt directory, DirectoryPromptRegistry._scan() and DirectoryPromptRegistry.get() can follow a link outside the registry root and disclose a file, while DirectoryPromptRegistry.set(), DirectoryPromptRegistry._save(), and DirectoryPromptRegistry._load() can read or overwrite an external link target. The issue requires attacker influence over the registry directory or its extracted contents. This issue is fixed in version 2.5.1.

### References

- [https://github.com/masci/banks/security/advisories/GHSA-556j-vv39-8rqv](https://github.com/masci/banks/security/advisories/GHSA-556j-vv39-8rqv) (`x_refsource_CONFIRM`)
- [https://github.com/masci/banks/pull/79](https://github.com/masci/banks/pull/79) (`x_refsource_MISC`)
- [https://github.com/masci/banks/commit/23ed13e50b4e217693fa5f9c30943fac8a41582f](https://github.com/masci/banks/commit/23ed13e50b4e217693fa5f9c30943fac8a41582f) (`x_refsource_MISC`)
- [https://github.com/masci/banks/releases/tag/v2.5.1](https://github.com/masci/banks/releases/tag/v2.5.1) (`x_refsource_MISC`)

## [CVE-2026-107717](https://tracker.security.nixos.org/suggestions/by-id/50377) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107717))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Banks: User-controlled prompt input can be parsed as privileged chat messages**
Banks generates meaningful LLM prompts using a simple template language. Prior to 2.5.0, Banks Prompt.chat_messages() attempts to parse every line of rendered template output as ChatMessage JSON. When an application renders untrusted data and passes the returned ChatMessage objects to an LLM provider, attacker-controlled JSON can cross the prompt boundary and become a system, assistant, or tool message because ChatMessage.role accepts arbitrary strings. This can override application instructions, alter the intended prompt structure, or confuse downstream tool and message handling. This issue is fixed in version 2.5.0.

### References

- [https://github.com/masci/banks/security/advisories/GHSA-hmq2-7hp6-7crh](https://github.com/masci/banks/security/advisories/GHSA-hmq2-7hp6-7crh) (`x_refsource_CONFIRM`)
- [https://github.com/masci/banks/pull/78](https://github.com/masci/banks/pull/78) (`x_refsource_MISC`)
- [https://github.com/masci/banks/commit/02172b816fb84f6a824cc09a8aca7416f53c12cb](https://github.com/masci/banks/commit/02172b816fb84f6a824cc09a8aca7416f53c12cb) (`x_refsource_MISC`)
- [https://github.com/masci/banks/releases/tag/v2.5.0](https://github.com/masci/banks/releases/tag/v2.5.0) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.banks` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.banks+in%3Atitle+-%3E+in%3Atitle))
  - 2.5.1@master
  - 2.2.0@release-25.11
  - 2.4.5@release-26.05
- `python314Packages.banks` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.banks+in%3Atitle+-%3E+in%3Atitle))
  - 2.5.1@master
  - 2.4.5@release-26.05

## Affected package maintainers

@fabaff

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572128
