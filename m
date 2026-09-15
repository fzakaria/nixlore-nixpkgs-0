From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ASTEVAL: Sandbox Escape via BaseException Subclasses
Date: Tue, 15 Sep 2026 07:07:39 +0000
Message-ID: <563477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563477
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2578)

## [CVE-2026-55244](https://nvd.nist.gov/vuln/detail/CVE-2026-55244)

**5.0 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**ASTEVAL: Sandbox Escape via BaseException Subclasses**
ASTEVAL is an evaluator of Python expressions and statements. Prior to 1.0.9, FROM_PY in asteval/astutils.py exposes BaseException, SystemExit, KeyboardInterrupt, and GeneratorExit to expressions evaluated by asteval.Interpreter.eval(), while run() and eval() in asteval/asteval.py catch Exception rather than these non-Exception BaseException subclasses. When an attacker-controlled expression raises one of these classes, on_raise() passes the class to raise_exception(), and the resulting exception bypasses the interpreter's safety handlers and propagates into the calling application. A consuming service that evaluates untrusted expressions can therefore be terminated or have signal and cleanup handling disrupted, causing denial of service. The separately documented read-only open() capability is not part of this vulnerability. This issue is fixed in version 1.0.9.

### References

- [https://github.com/lmfit/asteval/security/advisories/GHSA-89v8-rhwq-hf77](https://github.com/lmfit/asteval/security/advisories/GHSA-89v8-rhwq-hf77) (`x_refsource_CONFIRM`)
- [https://github.com/lmfit/asteval/pull/153](https://github.com/lmfit/asteval/pull/153) (`x_refsource_MISC`)
- [https://github.com/lmfit/asteval/commit/9c625b3674f8d05f206708bb85afca17a87694a4](https://github.com/lmfit/asteval/commit/9c625b3674f8d05f206708bb85afca17a87694a4) (`x_refsource_MISC`)
- [https://github.com/lmfit/asteval/commit/c49c99a67acb63eb7410231932250bd820380e45](https://github.com/lmfit/asteval/commit/c49c99a67acb63eb7410231932250bd820380e45) (`x_refsource_MISC`)
- [https://github.com/lmfit/asteval/releases/tag/1.0.9](https://github.com/lmfit/asteval/releases/tag/1.0.9) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.asteval` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.asteval+in%3Atitle+-%3E+in%3Atitle))
  - 1.0.8@nixos-26.05
  - 1.0.9@nixos-unstable
- `python314Packages.asteval` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.asteval+in%3Atitle+-%3E+in%3Atitle))
  - 1.0.8@nixos-26.05
  - 1.0.9@nixos-unstable
Affected package maintainers: cc @fabaff

### Additional comment
```
Needs a backport
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563477
