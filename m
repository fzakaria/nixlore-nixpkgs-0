From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aider 0.86.2 Remote Code Execution via .aider.conf.yml
Date: Sat, 05 Sep 2026 11:20:33 +0000
Message-ID: <560177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560177
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2515)

## [CVE-2026-85674](https://nvd.nist.gov/vuln/detail/CVE-2026-85674)

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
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

**aider 0.86.2 Remote Code Execution via .aider.conf.yml**
aider (aider-chat) automatically loads a .aider.conf.yml configuration file from the root of the git repository it is launched in. A crafted repository can set test-cmd (executed at startup) or lint-cmd (executed on the first file edit), which aider runs through a shell (subprocess with shell=True) without any user confirmation, LLM interaction, or API key. Consequently, a user who clones and runs aider inside an attacker-supplied repository achieves arbitrary command execution on their machine. The behavior is long-standing and was confirmed on 0.86.3.dev (current main).

### References

- [GitHub Issue #5254](https://github.com/Aider-AI/aider/issues/5254) (`issue-tracking`)
- https://github.com/Aider-AI/aider/blob/v0.86.2/aider/main.py (`technical-description`)
- [VulnCheck Advisory: aider 0.86.2 Remote Code Execution via .aider.conf.yml](https://www.vulncheck.com/advisories/aider-0.86.2-remote-code-execution-via-aider-conf-yml) (`third-party-advisory`)

### Affected packages

- `aider-chat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `aider-chat-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat-full+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `pkgsRocm.aider-chat` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `aider-chat-with-help` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat-with-help+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `aider-chat-with-bedrock` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat-with-bedrock+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `aider-chat-with-browser` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat-with-browser+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `pkgsRocm.aider-chat-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat-full+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `aider-chat-with-playwright` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+aider-chat-with-playwright+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `pkgsRocm.aider-chat-with-help` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat-with-help+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `pkgsRocm.vimPlugins.aider-nvim` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vimPlugins.aider-nvim+in%3Atitle+-%3E+in%3Atitle))
  - 0.7.0@nixos-26.05
  - 0.7.0@nixos-unstable
- `pkgsRocm.aider-chat-with-bedrock` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat-with-bedrock+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `pkgsRocm.aider-chat-with-browser` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat-with-browser+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
- `pkgsRocm.aider-chat-with-playwright` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.aider-chat-with-playwright+in%3Atitle+-%3E+in%3Atitle))
  - 0.86.1@nixos-26.05
  - 0.86.1@nixos-unstable
Affected package maintainers: cc @yzx9, @happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/560177
