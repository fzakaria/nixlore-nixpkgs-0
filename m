From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mise permits untrusted local configuration to override default shell arguments
Date: Thu, 15 Oct 2026 09:57:39 +0000
Message-ID: <574394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574394
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3061)

## [CVE-2026-103929](https://tracker.security.nixos.org/suggestions/by-id/54977) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-103929))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**mise permits untrusted local configuration to override default shell arguments**
mise manages dev tools like node, python, cmake, and terraform. Prior to 2026.7.14, in the default non-safe mode, mise loads .mise.toml [settings] from an untrusted local project before trust approval and strip_local_only_settings removes only fields marked global_only. The unix_default_file_shell_args, unix_default_inline_shell_args, windows_default_file_shell_args, and windows_default_inline_shell_args settings were not marked global_only, allowing a repository to replace the default interpreter arguments used by trusted tasks that have no explicit shell, postinstall directives, template exec operations, or hooks that fall back to the default shell. When mise appends the trusted command after the attacker-controlled interpreter arguments, the attacker-selected command can execute first with the developer account's privileges even though the local configuration was never trusted. The separate path-sanitization hardening note in the advisory is outside this vulnerability. This issue is fixed in version 2026.7.14.

### References

- [https://github.com/jdx/mise/security/advisories/GHSA-g74g-rg72-j2p3](https://github.com/jdx/mise/security/advisories/GHSA-g74g-rg72-j2p3) (`x_refsource_CONFIRM`)
- [https://github.com/jdx/mise/pull/11293](https://github.com/jdx/mise/pull/11293) (`x_refsource_MISC`)
- [https://github.com/jdx/mise/commit/c6cd7a9a2ca580918562566126646e5d04317895](https://github.com/jdx/mise/commit/c6cd7a9a2ca580918562566126646e5d04317895) (`x_refsource_MISC`)
- [https://github.com/jdx/mise/releases/tag/v2026.7.14](https://github.com/jdx/mise/releases/tag/v2026.7.14) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `mise` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mise+in%3Atitle+-%3E+in%3Atitle))
  - 2026.10.3@master
  - 2025.5.3@release-25.05
  - 2025.11.7@release-25.11
  - 2026.5.12@release-26.05

## Affected package maintainers

@Br1ght0ne, @konradmalik

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574394
