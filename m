From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ModelScope 1.11.0 to before 1.40.1 Unsafe Reflection RCE via syncdreamer.yaml
Date: Thu, 19 Nov 2026 11:03:20 +0000
Message-ID: <590368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590368
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3530)

## [CVE-2026-130839](https://tracker.security.nixos.org/suggestions/by-id/73719) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-130839))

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

**ModelScope 1.11.0 to before 1.40.1 Unsafe Reflection RCE via syncdreamer.yaml**
ModelScope 1.11.0 to before 1.40.1 contains an unsafe reflection vulnerability in the image-to-3D SyncDreamer pipeline that allows remote attackers to execute code via crafted model configuration. Attackers can publish a model whose syncdreamer.yaml target field makes instantiate_from_config() import and instantiate any class with controlled params, without an allowlist or trust_remote_code check, executing code when victims load it.

### References

- https://github.com/modelscope/modelscope/pull/1788 (`patch`, `issue-tracking`)
- https://github.com/modelscope/modelscope/commit/563133cfbc7af7891498d9928a1b018fa42ce30b (`patch`)
- [ModelScope v1.40.1 Release Notes](https://github.com/modelscope/modelscope/releases/tag/v1.40.1) (`release-notes`)
- https://github.com/modelscope/modelscope/blob/v1.40.0/modelscope/models/cv/image_to_3d/ldm/util.py (`technical-description`)
- https://github.com/modelscope/modelscope/blob/v1.40.0/modelscope/pipelines/cv/image_to_3d_pipeline.py (`technical-description`)
- [VulnCheck Advisory: ModelScope 1.11.0 to before 1.40.1 Unsafe Reflection RCE via syncdreamer.yaml](https://www.vulncheck.com/advisories/modelscope-1.11.0-to-before-1.40.1-unsafe-reflection-rce-via-syncdreamer-yaml) (`third-party-advisory`)

## Affected packages

- `python313Packages.modelscope` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.modelscope+in%3Atitle))
  - 1.39.1@master
  - 1.37.0@release-26.05
- `python314Packages.modelscope` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.modelscope+in%3Atitle))
  - 1.39.1@master
  - 1.37.0@release-26.05

## Affected package maintainers

@ryan4yin, @kyehn

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590368
