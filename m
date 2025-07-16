From: "AyushmaanAggarwal" <AyushmaanAggarwal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: `--sudo` isn't a known option
Date: Wed, 16 Jul 2025 00:36:31 +0000
Message-ID: <425637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425637
X-GitHub-Login: AyushmaanAggarwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When running `nixos-rebuild switch --use-remote-sudo`, the shell warns that `--use-remote-sudo` is deprecated, but replacing `--use-remote-sudo` with `--sudo` gives an unknown option error.

### Steps to reproduce

The following shell commands show that the warning with `--use-remote-sudo` and error with `--sudo`
```
$ nixos-rebuild --use-remote-sudo switch --flake <path to nixconfig>#<host> --target-host nixadmin@<host>   
nixos-rebuild: warning: --use-remote-sudo is deprecated, use --sudo instead
building the system configuration.
...

$ nixos-rebuild --sudo switch --flake <path to nixconfig>#<host> --target-host nixadmin@<host>   
/nix/store/wvsnkfcki8mvx0sgd0dai0rlmj366qbn-nixos-rebuild/bin/nixos-rebuild: unknown option `--sudo'
```
The following shell commands show that nixos-rebuild is using the nixos-rebuild-ng package 0.0.0
```
$ which nixos-rebuild                              
/run/current-system/sw/bin/nixos-rebuild

$ readlink /run/current-system/sw/bin/nixos-rebuild                                        
/nix/store/nmg1ksa23fpsl631x3n8lnp9467vqiqi-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild
 ```
### Expected behaviour

`--sudo` doesn't give any error

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425637
