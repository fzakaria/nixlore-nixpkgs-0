From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: File Browser: ScopedFs follows a dangling symlink on write, letting a scoped user create files outside their scope
Date: Thu, 09 Jul 2026 09:17:59 +0000
Message-ID: <539886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539886
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2110)

## [CVE-2026-55668](https://nvd.nist.gov/vuln/detail/CVE-2026-55668)

**6.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:C/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**File Browser: ScopedFs follows a dangling symlink on write, letting a scoped user create files outside their scope**
File Browser provides a web file managing interface. Prior to 2.63.16, ScopedFs validates the nearest existing ancestor of a dangling symlink as in scope and then follows the symlink during file creation, allowing an authenticated user with Create and Modify permissions to create attacker-controlled files outside the user's scope. This issue is fixed in version 2.63.16.

### References

- [https://github.com/filebrowser/filebrowser/security/advisories/GHSA-8wc8-hf36-mjh9](https://github.com/filebrowser/filebrowser/security/advisories/GHSA-8wc8-hf36-mjh9) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/filebrowser/filebrowser/commit/64511ce45e3be379e965f7f4fb0929a068d5bb81](https://github.com/filebrowser/filebrowser/commit/64511ce45e3be379e965f7f4fb0929a068d5bb81) (`x_refsource_MISC`)
- [https://github.com/filebrowser/filebrowser/releases/tag/v2.63.16](https://github.com/filebrowser/filebrowser/releases/tag/v2.63.16) (`x_refsource_MISC`)

### Affected packages

- `filebrowser` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+filebrowser+in%3Atitle+-%3E+in%3Atitle))
  - 2.63.3@nixos-26.05
  - 2.63.14@nixos-unstable
Affected package maintainers: cc @HritwikSinghal

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539886
