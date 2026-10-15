From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vnote: security issues <= 4.3.0
Date: Thu, 15 Oct 2026 06:34:10 +0000
Message-ID: <574278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574278
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3017)

## [CVE-2026-86022](https://tracker.security.nixos.org/suggestions/by-id/52253) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-86022))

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

**VNote: Argument injection to arbitrary command execution via crafted note filename in external-program handling**
VNote is a note-taking platform. Prior to 4.3.0, SessionConfig::ExternalProgram::fetchCommand wraps a note path in double quotes and substitutes it into a command string that QProcess::start(const QString&) reparses into arguments through ProcessUtils::startDetached. The automatic path in src/controllers/viewareacontroller.cpp and the Open With path in src/controllers/notebooknodecontroller.cpp both reach this sink. On Linux and macOS, an attacker-controlled double quote in a POSIX note filename can terminate the quoted path and add arguments to the victim's configured external program. If the configured program supports an argument that executes commands, such as the vim or gvim -c option, the injected arguments can execute arbitrary commands as the user. This issue is fixed in version 4.3.0.

### References

- [https://github.com/vnotex/vnote/security/advisories/GHSA-6m2r-wm6v-c8qp](https://github.com/vnotex/vnote/security/advisories/GHSA-6m2r-wm6v-c8qp) (`x_refsource_CONFIRM`)
- [https://github.com/vnotex/vnote/commit/4abaacdb8dd110d279f3290ad7e69f20b2604602](https://github.com/vnotex/vnote/commit/4abaacdb8dd110d279f3290ad7e69f20b2604602) (`x_refsource_MISC`)
- [https://github.com/vnotex/vnote/releases/tag/v4.3.0](https://github.com/vnotex/vnote/releases/tag/v4.3.0) (`x_refsource_MISC`)

## [CVE-2026-86016](https://tracker.security.nixos.org/suggestions/by-id/53830) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-86016))

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:H/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**VNote: Stored XSS via YAML Frontmatter Leading to Local File Read and Remote Exfiltration**
VNote is a note-taking platform. Prior to 4.3.0, VNote uses the assignment `preNode.innerHTML = p_metaData` in src/data/extra/web/js/markdownit.js to insert YAML frontmatter metadata into a pre element before the protectFromXss sanitization path runs. Opening an attacker-supplied Markdown note can therefore execute stored JavaScript in the file:// viewer context. Because QWebEngineSettings::LocalContentCanAccessRemoteUrls enables local content to access remote URLs, the script can read reachable local note files and transmit their contents to a remote server without further interaction after the note is opened. This issue is fixed in version 4.3.0.

### References

- [https://github.com/vnotex/vnote/security/advisories/GHSA-vfhj-c636-h59x](https://github.com/vnotex/vnote/security/advisories/GHSA-vfhj-c636-h59x) (`x_refsource_CONFIRM`)
- [https://github.com/vnotex/vnote/commit/7371efde531312eb24beb982fb5fdd73469cb171](https://github.com/vnotex/vnote/commit/7371efde531312eb24beb982fb5fdd73469cb171) (`x_refsource_MISC`)
- [https://github.com/vnotex/vnote/releases/tag/v4.3.0](https://github.com/vnotex/vnote/releases/tag/v4.3.0) (`x_refsource_MISC`)

## Affected packages

- `vnote` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vnote+in%3Atitle+-%3E+in%3Atitle))
  - 3.20.1@master
  - 3.19.2-unstable-2025-10-12@release-25.11
  - 3.20.1@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574278
