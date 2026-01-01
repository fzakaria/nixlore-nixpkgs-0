From: "imran-iq" <imran-iq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fish tests are flaky
Date: Thu, 01 Jan 2026 19:29:39 +0000
Message-ID: <475999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475999
X-GitHub-Login: imran-iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I am not too sure, I just have fish set as my default shell and it fails to compile for aarch64-linux (takes a really long time because my host is x86 and its being cross compiled for an arm vm)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318231869

### Relevant log output

From hydra:
```console
tests/pexpects/wait.py                                           FAILED    6819 ms
Failed to match pattern: prompt 12
wait.py:47: timeout from expect_prompt()
<SNIP>
188 / 189 passed (39 skipped)
Failed tests:
    tests/pexpects/wait.py
FAILED: [code=1] CMakeFiles/fish_run_tests /build/source/build/CMakeFiles/fish_run_tests
```
Locally:
```console
187 / 189 passed (39 skipped)
Failed tests:
    tests/checks/noshebang.fish
    tests/pexpects/torn_escapes.py
FAILED: [code=1] CMakeFiles/fish_run_tests
```
### Additional context

Related issue: https://github.com/NixOS/nixpkgs/issues/475953

Failure is different locally than in hydra but looks like something to do with slow/bad timeout tests?

Looks like there was an issue with aarch64-darwin aswell and tests were disabled: https://github.com/NixOS/nixpkgs/pull/462589

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251231.fe575ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20251230-dev_22b33b9
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/imran/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/imran/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/imran/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/imran/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lkzinwj2j1n0ib9l7824n1abyh7xqcgd-lix-2.95.0-pre20251230-dev_22b33b9/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/y01isf2lfvjjqnmjln2jiknqkba9sl25-source`
```
### Notify maintainers

@adamcstephens @cole-h @winterqt @SigmaSquadron @R-VdP @lonerOrz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475999
