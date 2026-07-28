From: "maartenberg" <maartenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.systemd-python: Unable to read from journald since `buildInputs` change
Date: Tue, 28 Jul 2026 12:08:18 +0000
Message-ID: <546650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546650
X-GitHub-Login: maartenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Since https://github.com/NixOS/nixpkgs/pull/522372 it appears that the functionality in the `systemd-python` package for reading from journald is broken. Before this PR the package is able to read messages from the journal, while after the change reading entries from the journal returns an empty dict `{}`.

### Steps to reproduce

The following Python script reproduces the issue:
```python3
# repro.py
import systemd.journal

reader = systemd.journal.Reader()
assert reader.get_next() != {}, "Could not read any message"
print("OK")
```
The script can be invoked with the systemd-python version just before/after #522372 with the following files:
```nix
# before.nix: commit immediately before merging #522372
let
  pkgs = import (builtins.getFlake "nixpkgs/57c1935") {};
in pkgs.python3.withPackages (p: [p.systemd-python])
```
```nix
# after.nix: commit merging #522372
let
  pkgs = import (builtins.getFlake "nixpkgs/4409678") {};
in pkgs.python3.withPackages (p: [p.systemd-python])
```
```nix
# latest.nix: latest nixpkgs master at the time of writing
let
  pkgs = import (builtins.getFlake "nixpkgs/f536d5c") {};
in pkgs.python3.withPackages (p: [p.systemd-python])
```
Run as follows:
```console
$ nix --extra-experimental-features 'nix-command flakes' shell -f before.nix -c python3 repro.py
OK

$ nix --extra-experimental-features 'nix-command flakes' shell -f after.nix -c python3 repro.py
Traceback (most recent call last):
  File "/home/maarten/scratch/systemd-journal-repro/repro.py", line 4, in <module>
    assert reader.get_next() != {}, "Did not read any messages"
           ^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: Did not read any messages

$ nix --extra-experimental-features 'nix-command flakes' shell -f latest.nix -c python3 repro.py
Traceback (most recent call last):
  File "/home/maarten/scratch/systemd-journal-repro/repro.py", line 4, in <module>
    assert reader.get_next() != {}, "Did not read any messages"
           ^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: Did not read any messages
```
### Expected behaviour

I would expect `python-systemd` to continue to be able to read from the journal.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

This issue was spotted using Nixpkgs on Ubuntu, but also reproduces in a NixOS live environment.
To reproduce the issue I used [this minimal ISO](https://releases.nixos.org/nixos/26.05/nixos-26.05.6200.8623c4c20aa4/nixos-minimal-26.05.6200.8623c4c20aa4-x86_64-linux.iso).

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.40, NixOS, 26.05 (Yarara), 26.05.6200.8623c4c20aa4`
- multi-user?: `yes`
- sandbox?: `yes`
- version: `nix-env (Nix) 2.34.8`
- channels(root): `"nixos-26.05.6200.8623c4c20aa4"`
- nixpkgs: `/nix/store/m63l3x6gvyr9jbd546ycsfg6pk2cw7j2-nixos-26.05.6200.8623c4c20aa4/nixos`

### Notify maintainers

@RaitoBezarius

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546650
