From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Joker linter executed project-local .jokerd/linter.* files during linting
Date: Thu, 29 Oct 2026 14:21:58 +0000
Message-ID: <580530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580530
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3213)

## [CVE-2026-59172](https://tracker.security.nixos.org/suggestions/by-id/63059) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-59172))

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

**Joker linter executed project-local .jokerd/linter.* files during linting**
Joker is a small Clojure interpreter, linter and formatter written in Go. Prior to 1.8.2, `joker --lint <file>` walks upward from the linted file to locate a `.jokerd/` directory and executes matching `linter.*` files before linting. Those files contain executable Joker/Clojure code, so linting a file inside an untrusted repository can execute repository-supplied code with the linter user's privileges. Editor integrations and CI jobs that automatically lint checked-out source can trigger this behavior. The patch stops executing project-local linter customizations and loads executable customization only from the user's home directory. This issue is fixed in version 1.8.2.

### References

- [https://github.com/candid82/joker/security/advisories/GHSA-m835-3cm9-rggg](https://github.com/candid82/joker/security/advisories/GHSA-m835-3cm9-rggg) (`x_refsource_CONFIRM`)
- [https://github.com/candid82/joker/commit/f207521ef8abc22f30740591c3de5062c1aa628c](https://github.com/candid82/joker/commit/f207521ef8abc22f30740591c3de5062c1aa628c) (`x_refsource_MISC`)
- [https://github.com/candid82/joker/tree/v1.8.2](https://github.com/candid82/joker/tree/v1.8.2) (`x_refsource_MISC`)

## Affected packages

- `joker` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+joker+in%3Atitle+-%3E+in%3Atitle))
  - 1.5.8@master
  - 1.5.8@release-26.05

## Affected package maintainers

@andrestylianos

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580530
