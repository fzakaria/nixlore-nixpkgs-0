From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: nix-copy-closure applies NIX_SSHOPTS after default values nullifying users custom options
Date: Wed, 19 Nov 2025 19:52:01 +0000
Message-ID: <463271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463271
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using `NIX_SSHOPTS` it is applied after the default options during the `nix-copy-closure`, this makes it so that the user specified ControlPath among others are ignored.
This is particularly noticeable when using security keys and have already prepared a ControlPath for the session.
The initial connection (step: `nix-copy-closure`) always asks the user to authenticate with the security key while the subsequent steps all seem to be supplying the options in the correct order.

## Steps highlighting order of option
3 excerpts from the log highlighting the order of the environment variables

`NIX_SSHOPTS` is the user supplied environment variable
`SSH_DEFAULT_OPTS` is the name of the internal variable used in `nixos-rebuild-ng` as seen in https://github.com/NixOS/nixpkgs/blob/6c634f7efae329841baeed19cdb6a8c2fc801ba1/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py#L16-L23

### step 1: `nix-copy-closure`
```
                                                                                                                                                                                                                                                / ----------------------------------- SSH_DEFAULT_OPTS ----------------------------------- \
debug: nixos_rebuild.process: calling run with args=['nix-copy-closure', '-v', '--to', 'root@cache', PosixPath('/nix/store/lig85qlya8xrfwwgis3dx269alf0vkdg-nixos-system-cache-25.11.20251105.ffcdcf9')], kwargs={}, extra_env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.js3p4el_/ssh-%n -o ControlPersist=60 -o ControlPath=~/.ssh/controlmasters-%r@%h:%p -F /dev/null'}
                                                                                                                                                                                                                                                                                                                                             \ --------------------- NIX_SSHOPTS  --------------------- /
```
### step 2: `test -d /run/systemd/system`
```
                                                                                                                                   / ------------------------------------------- SSH_DEFAULT_OPTS ------------------------------------------- \
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlPath=~/.ssh/controlmasters-%r@%h:%p', '-F', '/dev/null', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.js3p4el_/ssh-%n', '-o', 'ControlPersist=60', 'root@cache', '--', 'test', '-d', '/run/systemd/system'], kwargs={}, extra_env=None
                                                            \ ------------------------- NIX_SSHOPTS  ------------------------- /
```
### step 3: `...switch-to-configuration test`
```
                                                                                                                                   / ------------------------------------------- SSH_DEFAULT_OPTS ------------------------------------------- \
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlPath=~/.ssh/controlmasters-%r@%h:%p', '-F', '/dev/null', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.js3p4el_/ssh-%n', '-o', 'ControlPersist=60', 'root@cache', '--', 'env', 'NIXOS_INSTALL_BOOTLOADER=0', 'systemd-run', '-E', 'LOCALE_ARCHIVE', '-E', 'NIXOS_INSTALL_BOOTLOADER', '--collect', '--no-ask-password', '--pipe', '--quiet', '--service-type=exec', '--unit=nixos-rebuild-switch-to-configuration', '/nix/store/lig85qlya8xrfwwgis3dx269alf0vkdg-nixos-system-cache-25.11.20251105.ffcdcf9/bin/switch-to-configuration', 'test'], kwargs={}, extra_env={'NIXOS_INSTALL_BOOTLOADER': '0'}
                                                            \ ------------------------- NIX_SSHOPTS  ------------------------- /
```
### Steps to reproduce
```
export NIX_SSHOPTS="-o ControlPath=~/.ssh/controlmasters-%r@%h:%p -F /dev/null"
nixos-rebuild \
  --target-host "<YOUR_TARGET_HOST>" \
  --flake ".#<FLAKE_FOR_TARGET>" \
  --verbose \
  test
```
### Expected behaviour

I expect the user defined SSH options to override the default.

### Screenshots

_No response_

### Relevant log output
```console
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."cache".config.system.build.nixos-rebuild', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
evaluating file '<nix/derivation-internal.nix>'
evaluating derivation 'git+file:///home/husjon/projects/nixos/nixos-servers#nixosConfigurations."cache".config.system.build.nixos-rebuild'...
warning: Git tree '/home/husjon/projects/nixos/nixos-servers' is dirty
evaluating file '/home/husjon/projects/nixos/nixos-servers/flake.nix'
evaluating file '/nix/store/x2k18hcbkq4ldraj8amwzcszwg397p06-source/flake.nix'
debug: nixos_rebuild.process: captured output with stdout='/nix/store/izkla22nrlzrqyfiy9pk02iqrd3niwp3-nixos-rebuild-ng-25.11\n', stderr=None
debug: nixos_rebuild.services: detected newer version of script, re-exec'ing, current=/nix/store/r9as4apaww96xsgwh1kf8skfpk7dfdd0-nixos-rebuild-ng-25.11/bin/nixos-rebuild, new=/nix/store/izkla22nrlzrqyfiy9pk02iqrd3niwp3-nixos-rebuild-ng-25.11/bin/nixos-rebuild
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."cache".config.system.build.toplevel', '-v', '--no-link'], kwargs={'stdout': -1}, extra_env=None
evaluating file '<nix/derivation-internal.nix>'
evaluating derivation 'git+file:///home/husjon/projects/nixos/nixos-servers#nixosConfigurations."cache".config.system.build.toplevel'...
warning: Git tree '/home/husjon/projects/nixos/nixos-servers' is dirty
evaluating file '/home/husjon/projects/nixos/nixos-servers/flake.nix'
evaluating file '/nix/store/x2k18hcbkq4ldraj8amwzcszwg397p06-source/flake.nix'
debug: nixos_rebuild.process: captured output with stdout='/nix/store/lig85qlya8xrfwwgis3dx269alf0vkdg-nixos-system-cache-25.11.20251105.ffcdcf9\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['nix-copy-closure', '-v', '--to', 'root@cache', PosixPath('/nix/store/lig85qlya8xrfwwgis3dx269alf0vkdg-nixos-system-cache-25.11.20251105.ffcdcf9')], kwargs={}, extra_env={'NIX_SSHOPTS': '-o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.js3p4el_/ssh-%n -o ControlPersist=60 -o ControlPath=~/.ssh/controlmasters-%r@%h:%p -F /dev/null'}
copying 0 paths...
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlPath=~/.ssh/controlmasters-%r@%h:%p', '-F', '/dev/null', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.js3p4el_/ssh-%n', '-o', 'ControlPersist=60', 'root@cache', '--', 'test', '-d', '/run/systemd/system'], kwargs={}, extra_env=None
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlPath=~/.ssh/controlmasters-%r@%h:%p', '-F', '/dev/null', '-o', 'ControlMaster=auto', '-o', 'ControlPath=/tmp/nixos-rebuild.js3p4el_/ssh-%n', '-o', 'ControlPersist=60', 'root@cache', '--', 'env', 'NIXOS_INSTALL_BOOTLOADER=0', 'systemd-run', '-E', 'LOCALE_ARCHIVE', '-E', 'NIXOS_INSTALL_BOOTLOADER', '--collect', '--no-ask-password', '--pipe', '--quiet', '--service-type=exec', '--unit=nixos-rebuild-switch-to-configuration', '/nix/store/lig85qlya8xrfwwgis3dx269alf0vkdg-nixos-system-cache-25.11.20251105.ffcdcf9/bin/switch-to-configuration', 'test'], kwargs={}, extra_env={'NIXOS_INSTALL_BOOTLOADER': '0'}
activating the configuration...
setting up /etc...
sops-install-secrets: Imported /etc/ssh/ssh_host_rsa_key as GPG key with fingerprint 2062be04eaf8c21273ffb2949287f6612525379b
sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint age14jwl2maj4d29z6fu2etttydwvkuvrlqwv8juu95kwdsj46dghyqs00kqnc
reloading user units for root...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
Done. The new configuration is /nix/store/lig85qlya8xrfwwgis3dx269alf0vkdg-nixos-system-cache-25.11.20251105.ffcdcf9
debug: nixos_rebuild.process: calling run with args=['ssh', '-o', 'ControlPath=/tmp/nixos-rebuild.js3p4el_/ssh-cache', '-O', 'exit', 'dummyhost'], kwargs={'capture_output': True}, extra_env=None
debug: nixos_rebuild.process: captured output with stdout='', stderr='Exit request sent.\n'
```
### Additional context

The problem is at the following lines where in the filter function, the user supplied options are applied after the default options.
https://github.com/NixOS/nixpkgs/blob/a3b21ddef6dd53259de7294b71a46ea4c75617f6/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py#L192-L194

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251115.1d4c883`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/k5s8fqk94zzga84iym6wvaqnhmq7ykwf-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/463271
