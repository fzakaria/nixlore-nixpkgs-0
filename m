From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish: babelfishTranslate needs babelfish on path
Date: Thu, 04 Sep 2025 09:24:36 +0000
Message-ID: <440098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440098
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When programs.fish.useBabelFish = true
then bash files are piped through babelFish using function babelfishTranslate

But this code requires babelfish to be on the path and the current code does not do that.

Commit https://github.com/NixOS/nixpkgs/commit/0445837cc7aeb9ad73c51f20ba0b71295be367cc seems to have broken this as previously babelfish would be picked up from nix store.

### Steps to reproduce

Have something in /etc/profile that sources other bash files.

### Expected behaviour

The full path to babelfish should be used (or useBabelFilsh = true should add babelfish to the path

### Screenshots

_No response_

### Relevant log output
```console
fish: Unknown command: babelfish
/etc/fish/shellInit.fish (line 1):
babelfish < /opt/orbstack-guest/etc/profile-early | source
^~~~~~~~^
from sourcing file /etc/fish/shellInit.fish
	called on line 5 of file /etc/fish/config.fish
from sourcing file /etc/fish/config.fish
	called on line 43 of file /nix/store/28sw33ddggf3mmmglxqrxrqikwbfsk5j-fish-4.0.2/etc/fish/config.fish
from sourcing file /nix/store/28sw33ddggf3mmmglxqrxrqikwbfsk5j-fish-4.0.2/etc/fish/config.fish
	called during startup
fish: Unknown command: babelfish
/etc/fish/shellInit.fish (line 3):
babelfish < /opt/orbstack-guest/etc/profile-late | source
^~~~~~~~^
from sourcing file /etc/fish/shellInit.fish
	called on line 5 of file /etc/fish/config.fish
from sourcing file /etc/fish/config.fish
	called on line 43 of file /nix/store/28sw33ddggf3mmmglxqrxrqikwbfsk5j-fish-4.0.2/etc/fish/config.fish
from sourcing file /nix/store/28sw33ddggf3mmmglxqrxrqikwbfsk5j-fish-4.0.2/etc/fish/config.fish
	called during startup
```
### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/7kikw5rk313fsd7qx4kh019d14wd491g-stdenv-linux
copying path '/nix/store/7kikw5rk313fsd7qx4kh019d14wd491g-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 6.15.11-orbstack-00539-g9885ebd8e3f4, NixOS, 25.11 (Xantusia), 25.11.20250802.7b6929d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - nixpkgs: `/nix/store/w6k541fhqpvhiiv5wyr588h1cakr64wp-source`

### Notify maintainers

@adamcstephens @cole-h @winterqt @SigmaSquadron @R-VdP

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440098
