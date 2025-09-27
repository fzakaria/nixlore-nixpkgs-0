From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nvidia: broken suspend with powerManagement
Date: Sat, 27 Sep 2025 15:11:49 +0000
Message-ID: <446671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446671
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when using the `hardware.nvidia.powerManagement` option, units named `nvidia-{suspend, hibernate, resume}.service` are created, which all run a shell script at `{nvidiaPackage}/bin/nvidia-sleep.sh`.

it appears something has changed recently in said script, whose shebang currently points to `/bin/bash` and remains unpatched in the nixos build. this results in a silent failure to suspend for users with these options enabled.

the fix should be fairly trivial, but I'd rather someone more familiar with `nvidia-x11` be involved, as there's some manipulations I'm unclear about happening already.

for anyone else affected; a workaround for now is:

```nix
  systemd.services = {
    nvidia-suspend.serviceConfig.ExecStart = lib.mkForce "${lib.getExe pkgs.bash} ${config.hardware.nvidia.package.out}/bin/nvidia-sleep.sh 'suspend'";
    nvidia-hibernate.serviceConfig.ExecStart = lib.mkForce "${lib.getExe pkgs.bash} ${config.hardware.nvidia.package.out}/bin/nvidia-sleep.sh 'hibernate'";
    nvidia-resume.serviceConfig.ExecStart = lib.mkForce "${lib.getExe pkgs.bash} ${config.hardware.nvidia.package.out}/bin/nvidia-sleep.sh 'resume'";
  };
```
(I tried to map/merge this, it had strange behavior so I stuck to being explicit)

### Steps to reproduce

- set the following options:
```nix
hardware.nvidia = {
  package = config.boot.kernelPackages.nvidiaPackages.latest;
  modesetting.enable = true;
  powerManagement.enable = true;
  open = true;
};
```

- attempt to `systemctl suspend`, observe the lack of happenings and errors in `systemctl status nvidia-suspend.service`

### Expected behaviour

system suspends and restores

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/bolt/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/bolt/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/bolt/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bolt/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9a83ggmdgdbabzyv20fjm130clq873vg-lix-2.94.0-pre-20250912_d90e4a65812c/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`

### Notify maintainers

No module maintainers or `nvidia-x11/generic.nix` maintainers are listed, but related `nvidia-x11` machinery (likely place to fix this) appears to be most recently maintained by @Kiskae @NickCao @niklaskorz 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446671
