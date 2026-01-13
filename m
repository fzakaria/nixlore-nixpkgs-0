From: "Mellowchan" <Mellowchan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: config.system.build stucked at random: crng init done
Date: Tue, 13 Jan 2026 06:55:26 +0000
Message-ID: <479591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479591
X-GitHub-Login: Mellowchan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

During building NixOS VM images with higher filesystem sizes (>64GB) the process gets stucked at `random: crng init done `. Even after several hours there is no progress and cptofs under nixbld1 turns into sleeping process and there is no related r/w.
Interesting note is that is not happening when the filesystem is 16GB, then `random: crng init done` passes instantly.
This wasn't a case 1 year ago on NixOS 24.11.

### Steps to reproduce

Run: `nix build .#nixosConfigurations.build-qcow2.config.system.build.qcow2`

For this flake.nix:
```
{
  description = "Example Virtual Machine Configuration";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
  };
  outputs =
    { self, nixpkgs }:
    {
      nixosConfigurations = {
        # configuration for builidng qcow2 images
        build-qcow2 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./configuration.nix
            ./qcow.nix
          ];
        };
      };
    };
}
```

configuration.nix
```
{ ... }:

{
  system.stateVersion = "25.11";
}
```

qcow.nix
```
{  config,  lib,  pkgs,  modulesPath,  ...}:
{
  imports = [
    "${toString modulesPath}/profiles/qemu-guest.nix"
  ];

  fileSystems."/" = {
    device = "/dev/sda1";
    autoResize = true;
    fsType = "ext4";
  };

  boot.loader.grub.device = lib.mkDefault "/dev/sda";

  system.build.qcow2 = import "${modulesPath}/../lib/make-disk-image.nix" {
    inherit lib config pkgs;
    diskSize = 128 * 1024;
    format = "qcow2";
    partitionTableType = "hybrid";
  };
}
```

### Expected behaviour

`random: crng init done` passes instantly like it used to on NixOS 24.11

### Screenshots

_No response_

### Relevant log output

```console
nix build .#nixosConfigurations.build-qcow2.config.system.build.qcow2
[1/0/1 built, 0.0 MiB DL] building nixos-disk-image: [    3.666377] random: crng init done
```

### Additional context

I also managed to reproduce this error on non-WSL system.

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`
 ```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479591
