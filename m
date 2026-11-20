From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services/ttys/getty: console-getty.service fails to start in an Incus container by default
Date: Fri, 20 Nov 2026 02:14:54 +0000
Message-ID: <590710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590710
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Describe the bug

Due to a [bug in upstream *systemd*](https://github.com/systemd/systemd/issues/39036) the detection of a container environment fails, and *systemd* subsequently fails to setup the tty as specified in the upstream unit definition.

### Steps to reproduce

Running a freshly built *nixos-unstable* container image in Incus should yield a failing unit, though I haven't tested a minimal reproducer.
The [unit is enabled for all containers based on *config.boot.isContainer*](https://github.com/NixOS/nixpkgs/blob/3fa8acbc070dd90e4fca0ddf94ed5d7a891c889b/nixos/modules/services/ttys/getty.nix#L221) though, so it should be pretty universal.

### Expected behaviour

Units do not fail by default.

### Screenshots

_No response_

### Relevant log output

```console
Nov 20 01:29:16 id systemd[1]: Started Console Getty.
Nov 20 01:29:16 id (agetty)[6015]: console-getty.service: Failed to set up standard input: No such file or directory
Nov 20 01:29:16 id (agetty)[6015]: console-getty.service: Failed at step STDIN spawning /nix/store/8x4c8zah3fbnyckaic4sskjbw7d2y98n-util-linux-2.42.4-bin/bin/agetty: No such file or directory
Nov 20 01:29:16 id systemd[1]: console-getty.service: Main process exited, code=exited, status=208/STDIN
Nov 20 01:29:16 id systemd[1]: console-getty.service: Failed with result 'exit-code'.
```

### Additional context

While I personally think this is clearly an upstream bug and should be fixed in upstream *systemd*, historically speaking these issues have not been handled well by the project, so it would probably be good if NixOS shipped a workaround in e.g. *virtualisation/lxc-container.nix* or something.
Upstream Incus is [using a drop-in to adjust the unit](https://github.com/lxc/incus/pull/2554#issuecomment-3395197681) in their images, so a workaround exists in some shape or form.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.11 (Zokor), 26.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.97.0-dev-5aaf3b9
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4wga7kqs4hp9dy29sr1zz9k3fdm5cffg-lix-2.97.0-dev-5aaf3b9/share`
 - nixpkgs: `/nix/store/i9cdsgkysq52aicp999l08pjza8lznvk-source`

### Notify maintainers

module: @RossComputerGuy
incus package: @adamcstephens @aanderse @herbetom @megheaiulian

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590710
