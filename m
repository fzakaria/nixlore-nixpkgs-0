From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Path traversal in rebar3 via unvalidated dependency app names
Date: Tue, 13 Oct 2026 16:57:33 +0000
Message-ID: <573686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573686
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3015)

## [CVE-2026-103060](https://tracker.security.nixos.org/suggestions/by-id/51988) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-103060))

**7.5 HIGH** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:A/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Active (A)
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

**Path traversal in rebar3 via unvalidated dependency app names**
Improper Limitation of a Pathname to a Restricted Directory ('Path Traversal') vulnerability in erlang rebar3 allows a malicious package publisher to delete a directory outside the project's _build directory and extract package files into it when a developer fetches dependencies.

A package release's dependencies in a Hex registry carry an app field that names the dependency's OTP application. rebar3 uses this field as the dependency's name without validating it (rebar_packages:parse_deps/1) and builds the dependency's directory from that name (rebar_app_utils:dep_to_app/7). rebar_fetch:download_source_online/2 deletes that directory with rm -rf and moves the fetched package into it. hex.pm didn't restrict the field to a directory name before 2026-10-12, so a publisher could set it to a value such as ../../../../target. When a project depends on such a release directly or transitively, rebar3 get-deps deletes the directory the name resolves to and writes the dependency's files there. This happens before the dependency's own rebar.config.script is evaluated, and get-deps compiles nothing.

This issue affects rebar3: from 3.7.0-rc1 before 3.27.2.

### References

- [GitHub Advisory](https://github.com/erlang/rebar3/security/advisories/GHSA-6ggr-r7mh-2mv8) (`vendor-advisory`, `related`)
- [EEF CNA record for CVE-2026-103060](https://cna.erlef.org/cves/CVE-2026-103060.html) (`related`)
- [OSV record EEF-CVE-2026-103060](https://osv.dev/vulnerability/EEF-CVE-2026-103060) (`related`)
- [Introducing commit 56b7d88 in erlang/rebar3](https://github.com/erlang/rebar3/commit/56b7d88975aa8da6446857cfd92de0825024bf63) (`related`)
- [Fix commit e35282b in erlang/rebar3](https://github.com/erlang/rebar3/commit/e35282b26e499b1d9e8f30bba9dccd71cd8b02ba) (`patch`)

## Affected packages

- `rebar3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rebar3+in%3Atitle+-%3E+in%3Atitle))
  - 3.27.1@master
  - 3.25.1@release-25.11
  - 3.27.0@release-26.05
- `beam27Packages.rebar3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam27Packages.rebar3+in%3Atitle+-%3E+in%3Atitle))
  - 3.27.1@master
  - 3.25.1@release-25.11
  - 3.27.0@release-26.05
- `beam28Packages.rebar3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam28Packages.rebar3+in%3Atitle+-%3E+in%3Atitle))
  - 3.27.1@master
  - 3.25.1@release-25.11
  - 3.27.0@release-26.05
- `beam29Packages.rebar3` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+beam29Packages.rebar3+in%3Atitle+-%3E+in%3Atitle))
  - 3.27.1@master
  - 3.27.0@release-26.05

## Affected package maintainers

@ankhers, @DianaOlympos, @yurrriq, @happysalada, @gleber, @adamcstephens

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573686
