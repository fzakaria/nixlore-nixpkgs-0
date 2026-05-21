From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extension-update: skip Marketplace validation-failed versions
Date: Thu, 21 May 2026 20:01:56 +0000
Message-ID: <522775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522775
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`vscode_extension_update.py` previously selected the newest extension version
satisfying targetPlatform, prerelease, and engine constraints, without
inspecting whether the Marketplace had validated it. Versions that fail
validation (for example virus scan failures) are hidden from the Marketplace
UI and should not be packaged.

This change adds a `_version_passed_validation` helper and filters such
entries in `find_compatible_extension_version`. When the Marketplace API
response sets `validationResultMessage` to a payload whose `results` contain
`status: "failure"`, that version is skipped and the next compatible version
is considered.

Reproduced and verified against `vscode-extensions.anthropic.claude-code`,
where the API was returning a virus-scan-failed 2.1.146 entry while the
Marketplace UI still listed 2.1.145 as current. After the fix, the script
correctly falls back to 2.1.145.

Validation was manual: ran the updater against the affected extension and
confirmed it now selects 2.1.145, then ran `nixos-rebuild switch` against the
branch and built the resulting package successfully. No Nix files were
changed, and the updater has no test suite, so no automated tests apply.

Fixes #522773.
Relates to #482821.
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [ ] NixOS test(s) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests))
  - [ ] and/or package tests
  - [ ] or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/tree/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/tree/master/pkgs/test)
  - [ ] made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] 25.11 Release Notes are up to date with package changes in this PR
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522775
base-commit: f63936d79dd618842dcf87d6c8b2917cf7445345
