From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yt-dlp: security issues <2026.06.09
Date: Wed, 24 Jun 2026 12:28:15 +0000
Message-ID: <534922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534922
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1972)

## [CVE-2026-50019](https://nvd.nist.gov/vuln/detail/CVE-2026-50019)

**6.1 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**yt-dlp: File Downloader cookie leak with curl**
yt-dlp is a command-line audio/video downloader. From 2023.09.24 until 2026.06.09, if curl is used as an external downloader for yt-dlp, cookies may be leaked to an unintended host upon HTTP redirect or when the host for download fragments differs from their parent manifest's. At the file download stage, the cookies are passed by yt-dlp to the file downloader via --cookie. However, unless these are loaded from a file, this operation does not activate the cookie engine. As a result, curl will send cookies with requests to domains or paths for which the cookies are not scoped. This vulnerability is fixed in 2026.06.09.

### References

- [https://github.com/yt-dlp/yt-dlp/security/advisories/GHSA-f7j3-774f-rfhj](https://github.com/yt-dlp/yt-dlp/security/advisories/GHSA-f7j3-774f-rfhj) (`x_refsource_CONFIRM`)

### Affected packages

- `yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `python313Packages.yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `python314Packages.yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `python313Packages.yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `python314Packages.yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
Affected package maintainers: cc @SuperSandro2000, @FlameFlag

## [CVE-2026-50574](https://nvd.nist.gov/vuln/detail/CVE-2026-50574)

**8.3 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**yt-dlp: Arbitrary code execution via manifest downloads with aria2c**
yt-dlp is a command-line audio/video downloader. Prior to 2026.06.09, if aria2c is used as an external downloader for a fragmented manifest format (such as an HLS/DASH stream), yt-dlp passes insufficiently sanitized input to aria2c that allows an attacker to perform an arbitrary file write. On Windows platforms, this can lead to immediate arbitrary code execution. On non-Windows platforms, this can lead to arbitrary code execution upon the next invocation of yt-dlp. This vulnerability is fixed in 2026.06.09.

### References

- [https://github.com/yt-dlp/yt-dlp/security/advisories/GHSA-vx4q-3cr2-7cg2](https://github.com/yt-dlp/yt-dlp/security/advisories/GHSA-vx4q-3cr2-7cg2) (`x_refsource_CONFIRM`)

### Affected packages

- `yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `python313Packages.yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `python314Packages.yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
Affected package maintainers: cc @SuperSandro2000, @FlameFlag

## [CVE-2026-50023](https://nvd.nist.gov/vuln/detail/CVE-2026-50023)

**8.3 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**yt-dlp: Dangerous file type creation via insufficient filename sanitization (Bypass of CVE-2024-38519)**
yt-dlp is a command-line audio/video downloader. Prior to 2026.06.09, a vulnerability exists in yt-dlp that allows a remote attacker to write arbitrary OS-shortcut files (such as .desktop, .url, .webloc) to the user's filesystem, bypassing the remediation for CVE-2024-38519. The allowlist explicitly included the unsafe extensions .desktop, .url, and .webloc so that the functionality of the --write-link option (and its variants) could be preserved. These allowlist inclusions can be exploited by an attacker to write malicious OS-shortcut files in the context of a media or subtitles download. This vulnerability is fixed in 2026.06.09.

### References

- [https://github.com/yt-dlp/yt-dlp/security/advisories/GHSA-c6mh-fpjc-4pr3](https://github.com/yt-dlp/yt-dlp/security/advisories/GHSA-c6mh-fpjc-4pr3) (`x_refsource_CONFIRM`)
- [https://github.com/yt-dlp/yt-dlp/commit/e578e265f7c6ca94a74b30e0d8d6196a4d19fb6a](https://github.com/yt-dlp/yt-dlp/commit/e578e265f7c6ca94a74b30e0d8d6196a4d19fb6a) (`x_refsource_MISC`)
- [https://github.com/yt-dlp/yt-dlp-nightly-builds/releases/tag/2026.06.09.230517](https://github.com/yt-dlp/yt-dlp-nightly-builds/releases/tag/2026.06.09.230517) (`x_refsource_MISC`)
- [https://github.com/yt-dlp/yt-dlp/releases/tag/2026.06.09](https://github.com/yt-dlp/yt-dlp/releases/tag/2026.06.09) (`x_refsource_MISC`)

### Affected packages

- `yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `python313Packages.yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `python314Packages.yt-dlp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.yt-dlp+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `python312Packages.yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python312Packages.yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
- `python313Packages.yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
- `python314Packages.yt-dlp-light` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.yt-dlp-light+in%3Atitle+-%3E+in%3Atitle))
  - 2026.03.17@nixos-26.05
  - 2026.03.17@nixos-unstable
Affected package maintainers: cc @SuperSandro2000, @FlameFlag

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534922
