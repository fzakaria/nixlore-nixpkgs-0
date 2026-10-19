From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tinytag: Infinite loop when parsing certain M4A files containing invalid atoms
Date: Mon, 19 Oct 2026 09:36:59 +0000
Message-ID: <575914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575914
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3089)

## [CVE-2026-104266](https://tracker.security.nixos.org/suggestions/by-id/55666) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-104266))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**tinytag: Infinite loop when parsing certain M4A files containing invalid atoms**
tinytag is a Python library for reading audio file metadata. From 2.0.0 until 2.3.0, an M4A file containing a sub-atom with a size of zero inside a ---- atom can cause the metadata parser to stop advancing through the input. The custom-field atom traversal repeatedly processes the malformed location, causing an infinite loop and denying service to a program that reads the crafted file. This issue is fixed in version 2.3.0.

### References

- [https://github.com/tinytag/tinytag/security/advisories/GHSA-24cc-9352-h2pg](https://github.com/tinytag/tinytag/security/advisories/GHSA-24cc-9352-h2pg) (`x_refsource_CONFIRM`)
- [https://github.com/tinytag/tinytag/pull/326](https://github.com/tinytag/tinytag/pull/326) (`x_refsource_MISC`)
- [https://github.com/tinytag/tinytag/commit/9ada221ba44990cb02cd9002d992186e037b515e](https://github.com/tinytag/tinytag/commit/9ada221ba44990cb02cd9002d992186e037b515e) (`x_refsource_MISC`)
- [https://github.com/tinytag/tinytag/releases/tag/2.3.0](https://github.com/tinytag/tinytag/releases/tag/2.3.0) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `python313Packages.tinytag` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.tinytag+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@master
  - 2.1.1@release-25.05
  - 2.1.2@release-25.11
  - 2.2.1@release-26.05
- `python314Packages.tinytag` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.tinytag+in%3Atitle+-%3E+in%3Atitle))
  - 2.3.0@master
  - 2.2.1@release-26.05

## Affected package maintainers

@Sigmanificient

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575914
