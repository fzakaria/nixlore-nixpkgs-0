From: "snoble" <snoble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fish
Date: Mon, 17 Nov 2025 19:09:54 +0000
Message-ID: <462661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462661
X-GitHub-Login: snoble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Nixpkgs version
- Unstable (25.11)

## Steps to reproduce
1. Attempt to build fish from nixpkgs-unstable: `nix-build '<nixpkgs-unstable>' -A fish`
2. Build fails during test phase with `ModuleNotFoundError: No module named 'pexpect'`

## Can Hydra reproduce this build failure?
Yes, Hydra can reproduce this build failure.

Link to Hydra build job: https://hydra.nixos.org/job/nixpkgs/trunk/fish.x86_64-darwin

## Relevant log output
```
tests/pexpects/abbrs.py                                          FAILED     214 ms
Traceback (most recent call last):
  File "/private/tmp/nix-build-fish-4.2.1.drv-0/source/tests/pexpects/abbrs.py", line 2, in <module>
    from pexpect_helper import SpawnedProc
  File "/private/tmp/nix-build-fish-4.2.1.drv-0/source/tests/pexpect_helper.py", line 24, in <module>
    import pexpect
ModuleNotFoundError: No module named 'pexpect'
```
All tests in `tests/pexpects/` directory fail with the same error (32 tests total).

## Additional context
The fish package's test suite requires the `pexpect` Python module, but it is not included in the package's `checkInputs`. This violates the hermetic build principle - all test dependencies should be declared.

The `pexpect` package is available in nixpkgs as `python311Packages.pexpect` (and likely other Python versions), but it's not being passed to the test environment.

**Proposed fix:** Add `pexpect` to `checkInputs` in the fish package definition.

**Workaround:** Users can override fish with `doCheck = false` to skip tests, but this is not ideal.

## System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.29.0`
```
## Notify maintainers
Please notify the fish package maintainers listed at https://search.nixos.org/packages?channel=unstable&query=fish

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462661
