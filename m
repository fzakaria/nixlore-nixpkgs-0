From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apptainer: Incorrect path matching for 'limit container paths' directive
Date: Wed, 16 Sep 2026 11:42:09 +0000
Message-ID: <563862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563862
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2603)

## [CVE-2026-48785](https://nvd.nist.gov/vuln/detail/CVE-2026-48785)

**4.8 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:U/C:L/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Apptainer: Incorrect path matching for 'limit container paths' directive**
Apptainer is an open source container platform. Prior to version 1.5.1, Image.AuthorizedPath applies plain string-prefix matching to the limit container paths directive in apptainer.conf, so an allowed path such as /data/safe also authorizes a sibling path such as /data/safe-but-unsafe. A local user can consequently run a container from a directory outside the administrator's intended allowlist when Apptainer operates in setuid mode. Installations that do not use setuid mode or do not configure limit container paths are not affected, and unrestricted user namespaces already allow users to run containers of their choice. This issue is fixed in version 1.5.1.

### References

- [https://github.com/apptainer/apptainer/security/advisories/GHSA-cr2j-534f-mf3g](https://github.com/apptainer/apptainer/security/advisories/GHSA-cr2j-534f-mf3g) (`x_refsource_CONFIRM`)
- [https://github.com/apptainer/apptainer/pull/3549](https://github.com/apptainer/apptainer/pull/3549) (`x_refsource_MISC`)
- [https://github.com/apptainer/apptainer/commit/0ff35257420e0c6cb97dac11d305749c893e5214](https://github.com/apptainer/apptainer/commit/0ff35257420e0c6cb97dac11d305749c893e5214) (`x_refsource_MISC`)
- [https://github.com/apptainer/apptainer/releases/tag/v1.5.1](https://github.com/apptainer/apptainer/releases/tag/v1.5.1) (`x_refsource_MISC`)

### Affected packages

- `apptainer` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apptainer+in%3Atitle+-%3E+in%3Atitle))
  - 1.5.0@nixos-26.05
  - 1.5.0@nixos-unstable
- `apptainer-overriden-nixos` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+apptainer-overriden-nixos+in%3Atitle+-%3E+in%3Atitle))
  - 1.5.0@nixos-26.05
  - 1.5.0@nixos-unstable
Affected package maintainers: cc @jbedo, @ShamrockLee

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563862
