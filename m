From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apko dirFS has a symlink-following path traversal that allows multiple entry points to escape the build root
Date: Sun, 10 May 2026 16:16:18 +0000
Message-ID: <518746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518746
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42574](https://nvd.nist.gov/vuln/detail/CVE-2026-42574)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1450)
- affected package maintainers: cc @06kellyjac, @developer-guy

## Description

apko allows users to build and publish OCI container images built from apk packages. From version 0.14.8 to before version 1.2.5, a crafted .apk could install a TypeSymlink tar entry whose target pointed outside the build root, and a subsequent directory-creation or file-write entry in the same or later archive could traverse that symlink to reach host paths the build user could write to. This issue has been patched in version 1.2.5.

## References

- [https://github.com/chainguard-dev/apko/security/advisories/GHSA-qq3r-w4hj-gjp6](https://github.com/chainguard-dev/apko/security/advisories/GHSA-qq3r-w4hj-gjp6) (`x_refsource_CONFIRM`)
- [https://github.com/chainguard-dev/apko/pull/2187](https://github.com/chainguard-dev/apko/pull/2187) (`x_refsource_MISC`)
- [https://github.com/chainguard-dev/apko/commit/f5a96e1299ac81c7ea9441705ec467688086f442](https://github.com/chainguard-dev/apko/commit/f5a96e1299ac81c7ea9441705ec467688086f442) (`x_refsource_MISC`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

Affected packages
- `apko` (1.1.9@nixos-25.11, 1.2.4@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518746
