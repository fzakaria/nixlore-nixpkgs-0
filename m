From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yt-dlp: Downstream command injection via improper sanitization of yt-dlp --write-link output
Date: Thu, 09 Jul 2026 09:17:56 +0000
Message-ID: <539884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539884
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2108)

## [CVE-2026-55404](https://nvd.nist.gov/vuln/detail/CVE-2026-55404)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**yt-dlp: Downstream command injection via improper sanitization of yt-dlp --write-link output**
yt-dlp and youtube-dl are command-line audio/video downloaders. Prior to 2026.7.4, the --write-link, --write-url-link, and --write-desktop-link options can write .url or .desktop shortcut files using attacker-controlled webpage_url or filename metadata without sufficient validation or escaping, allowing malicious file:// URI injection on Windows or newline-based desktop entry key injection on Linux that can execute commands if the generated shortcut is opened. This issue is fixed in version 2026.7.4.

### References

- [https://github.com/yt-dlp/yt-dlp/security/advisories/GHSA-6v4j-43gg-vj32](https://github.com/yt-dlp/yt-dlp/security/advisories/GHSA-6v4j-43gg-vj32) (`x_refsource_CONFIRM`)
- [https://github.com/yt-dlp/yt-dlp/commit/b6590aaa1e3808155d69c9a79a797ae484163789](https://github.com/yt-dlp/yt-dlp/commit/b6590aaa1e3808155d69c9a79a797ae484163789) (`x_refsource_MISC`)
- [https://github.com/yt-dlp/yt-dlp/releases/tag/2026.07.04](https://github.com/yt-dlp/yt-dlp/releases/tag/2026.07.04) (`x_refsource_MISC`)

### Affected packages

- `yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.06.09@nixos-26.05
  - 2026.06.09@nixos-unstable
- `yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
  - 2026.06.09@nixos-26.05
  - 2026.06.09@nixos-unstable
- `python313Packages.yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.06.09@nixos-26.05
  - 2026.06.09@nixos-unstable
- `python314Packages.yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.06.09@nixos-26.05
  - 2026.06.09@nixos-unstable
- `python313Packages.yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
  - 2026.06.09@nixos-26.05
  - 2026.06.09@nixos-unstable
- `python314Packages.yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
  - 2026.06.09@nixos-26.05
  - 2026.06.09@nixos-unstable
Affected package maintainers: cc @4evy, @SuperSandro2000

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539884
