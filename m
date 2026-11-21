From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wcmatch: Polynomial-time ReDoS when matching untrusted names against multi-star patterns (default flags)
Date: Sat, 21 Nov 2026 13:19:18 +0000
Message-ID: <591301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591301
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3600)

## [CVE-2026-132276](https://tracker.security.nixos.org/suggestions/by-id/76848) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-132276))

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**wcmatch: Polynomial-time ReDoS when matching untrusted names against multi-star patterns (default flags)**
wcmatch is a Python library for wildcard file-name matching. Prior to 11.2, under the default flags, matching a non-matching attacker-controlled name against an application-supplied pattern containing several star wildcards separated by literals makes the lazy .? and [^/]? segments, including _STAR and _PATH_STAR emitted by _handle_star() in wcmatch/_wcparse.py, backtrack across possible splits, so a single comparison can consume prolonged CPU time. The pattern remains a developer-controlled constant and only the name is attacker-controlled; affected paths include fnmatch.fnmatch(), glob.globmatch(), and filesystem glob scans where another user can create names, without enabling extglob or any non-default flag. This issue is fixed in 11.2.

### References

- [https://github.com/facelessuser/wcmatch/security/advisories/GHSA-53pm-wgxf-c6qf](https://github.com/facelessuser/wcmatch/security/advisories/GHSA-53pm-wgxf-c6qf) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/facelessuser/wcmatch/commit/83491aadde57780330f993620083e979f645c80c](https://github.com/facelessuser/wcmatch/commit/83491aadde57780330f993620083e979f645c80c) (`x_refsource_MISC`)
- [https://github.com/facelessuser/wcmatch/releases/tag/11.2](https://github.com/facelessuser/wcmatch/releases/tag/11.2) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.wcmatch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.wcmatch+in%3Atitle))
  - 10.2.1@master
  - 10.1@release-26.05
- `python314Packages.wcmatch` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.wcmatch+in%3Atitle))
  - 10.2.1@master
  - 10.1@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591301
