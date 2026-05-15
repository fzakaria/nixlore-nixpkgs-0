From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mistune ReDoS in LINK_TITLE_RE allows denial of service with crafted Markdown titles
Date: Fri, 15 May 2026 14:51:23 +0000
Message-ID: <520517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520517
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33079](https://nvd.nist.gov/vuln/detail/CVE-2026-33079)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1611)
- affected package maintainers: cc @dotlambda

## Description

In versions 3.0.0a1 through 3.2.0 of Mistune, there is a ReDoS (Regular Expression Denial of Service) vulnerability in `LINK_TITLE_RE` that allows an attacker who can supply Markdown for parsing to cause denial of service. The regular expression used for parsing link titles contains overlapping alternatives that can trigger catastrophic backtracking. In both the double-quoted and single-quoted branches, a backslash followed by punctuation can be matched either as an escaped punctuation sequence or as two ordinary characters, creating an ambiguous pattern inside a repeated group. If an attacker supplies Markdown containing repeated ! sequences with no closing quote, the regex engine explores an exponential number of backtracking paths. This is reachable through normal Markdown parsing of inline links and block link reference definitions. A small crafted input can therefore cause significant CPU consumption and make applications using Mistune unresponsive.

## References

- [https://github.com/lepture/mistune/security/advisories/GHSA-8mp2-v27r-99xp](https://github.com/lepture/mistune/security/advisories/GHSA-8mp2-v27r-99xp) (`x_refsource_CONFIRM`, `exploit`)

Affected packages
- `python312Packages.mistune` (3.1.4@nixos-25.11)
- `python313Packages.mistune` (3.1.4@nixos-25.11, 3.2.0@nixos-unstable)
- `python314Packages.mistune` (3.2.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520517
