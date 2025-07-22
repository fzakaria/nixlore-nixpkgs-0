From: "TheGoldMonkey" <TheGoldMonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ly: no stdout/stderr when using ly's shell login
Date: Tue, 22 Jul 2025 10:33:25 +0000
Message-ID: <427414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427414
X-GitHub-Login: TheGoldMonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After logging in through ly's shell option, there is no stdout/stderr output to the terminal from commands. The output can be seen instead in systemd journal.

When not using ly's shell login, either by using a virtual terminal, ssh, or logging into a desktop environment, the terminals function properly.

### Steps to reproduce

1. Enable ly:
```nix
services.displayManager.ly = {
  enable = true;
};
```
2. Login with ly's shell option:
https://github.com/user-attachments/assets/d632c902-a48c-46f9-87d4-267524a88da1

3. Run commands:
* This outputs nothing to the terminal:
`ls -la`

* This command bypasses the redirect and outputs to the terminal as expected:
`echo "This message bypasses systemd-cat redirect" > /dev/tty`

* The output of the command can be seen in systemd journal:
`journalctl -f -t xsession > /dev/tty`

### Expected behaviour

`ls -la` should output to the terminal.

### Screenshots

https://github.com/user-attachments/assets/2f4937ef-7fdc-4c96-893c-14cb29828f1e

### Relevant log output
```console

```
### Additional context

This is likely due to the ly shell login starting to use the new `setup_cmd` config in 1.1.0.
* In 1.1.0, the setup scripts for X and Wayland were consolidated into one. Additionally, the shell login was changed to use that setup script.
    * https://codeberg.org/fairyglade/ly/releases/tag/v1.1.0
    * https://codeberg.org/fairyglade/ly/commit/6fbbb4eff0857ae32802ae216f99d4f66813d206
    * https://codeberg.org/fairyglade/ly/commit/1075c923efa4e52bbaf3e9014f3e389b232900bf

* In nixpkgs, the ly 1.0.3 -> 1.1.0 upgrade set `setup_cmd` to use the default session wrapper from displaymanager config.
    * https://github.com/NixOS/nixpkgs/commit/166babb622421c50178bf4863609d1eadaf6d65e#diff-9556d1c64d9a5e3dbc8b399657f77fcd5f49ffae1ea97701ae70b7831110e8e7L50

* By default, the displaymanager session wrapper uses systemd-cat to redirect stdout/stderr to the systemd journal.
    * https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L84
    * https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/display-managers/default.nix#L81

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/etc/nixos/submodules/nixpkgs` (there are no changes here)

### Notify maintainers

@wamserma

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427414
