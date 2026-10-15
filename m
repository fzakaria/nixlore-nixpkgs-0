From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asteval sandbox escape: arbitrary native memory read/write via numpy ctypes in default asteval Interpreter
Date: Thu, 15 Oct 2026 07:01:27 +0000
Message-ID: <574298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574298
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3029)

## [CVE-2026-102734](https://tracker.security.nixos.org/suggestions/by-id/53499) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102734))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**asteval sandbox escape: arbitrary native memory read/write via numpy ctypes in default asteval Interpreter**
asteval is a Python expression evaluator designed for restricted execution. Prior to 1.0.9, in asteval/astutils.py, the default Interpreter with numpy enabled exposes a ctypes type and permits from_address memory access. safe_getattr blocks the ctypes module but not reachable ctypes type objects, while attribute assignments use unfiltered setattr instead of safe_setattr. An attacker-controlled expression can derive an address with id, read memory through from_address, and write through an attribute assignment. The expression can read or corrupt arbitrary process memory, escape the intended sandbox, execute code, disclose secrets, or crash the host process. This issue is fixed in version 1.0.9.

### References

- [https://github.com/lmfit/asteval/security/advisories/GHSA-9w56-46f6-3qhx](https://github.com/lmfit/asteval/security/advisories/GHSA-9w56-46f6-3qhx) (`x_refsource_CONFIRM`)
- [https://github.com/lmfit/asteval/pull/153](https://github.com/lmfit/asteval/pull/153) (`x_refsource_MISC`)
- [https://github.com/lmfit/asteval/commit/a3e56e7f8ed567a4817684d94213b290359077b4](https://github.com/lmfit/asteval/commit/a3e56e7f8ed567a4817684d94213b290359077b4) (`x_refsource_MISC`)
- [https://github.com/lmfit/asteval/releases/tag/1.0.9](https://github.com/lmfit/asteval/releases/tag/1.0.9) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `python313Packages.asteval` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.asteval+in%3Atitle+-%3E+in%3Atitle))
  - 1.0.10@master
  - 1.0.7@release-25.11
  - 1.0.8@release-26.05
- `python314Packages.asteval` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.asteval+in%3Atitle+-%3E+in%3Atitle))
  - 1.0.10@master
  - 1.0.8@release-26.05

## Affected package maintainers

@fabaff

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574298
