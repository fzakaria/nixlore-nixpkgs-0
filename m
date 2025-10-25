From: "kuwii" <kuwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.fcitx5-qt
Date: Sat, 25 Oct 2025 16:14:10 +0000
Message-ID: <455577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455577
X-GitHub-Login: kuwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Here's a minimal repro. Put the following 2 files within a folder and then run `nixos-rebuild build-vm --flake /path/to/folder#repro --print-build-logs` can repro.

`flake.nix`:
```
{
  description = "repro";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }@inputs: {
    nixosConfigurations.repro = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
      ];
    };
  };
}
```

`configuration.nix`:
```
{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;
  nixpkgs.system = "x86_64-linux";

  boot.loader.systemd-boot.enable = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  i18n.inputMethod.enable = true;
  i18n.inputMethod.type = "fcitx5";
  i18n.inputMethod.fcitx5.addons = with pkgs; [ fcitx5-gtk fcitx5-chinese-addons fcitx5-mozc ];

  system.stateVersion = "25.11";
}
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
citx5-qt6> CMake Generate step failed.  Build files cannot be regenerated correctly.
error: Cannot build '/nix/store/0qy4sypfpw5bllzd3kqfwqvn1bchk84n-fcitx5-qt6-5.1.10.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/mw1s30mriq3vflg9pkck5ivpr7hhzcnv-fcitx5-qt6-5.1.10
       Last 25 log lines:
       >     KDE_INSTALL_INFODIR
       >     KDE_INSTALL_KCFGDIR
       >     KDE_INSTALL_KCONFUPDATEDIR
       >     KDE_INSTALL_KNOTIFY5RCDIR
       >     KDE_INSTALL_KSERVICES5DIR
       >     KDE_INSTALL_KSERVICETYPES5DIR
       >     KDE_INSTALL_KXMLGUI5DIR
       >     KDE_INSTALL_LIBDIR
       >     KDE_INSTALL_LIBEXECDIR
       >     KDE_INSTALL_LOCALEDIR
       >     KDE_INSTALL_LOCALSTATEDIR
       >     KDE_INSTALL_MANDIR
       >     KDE_INSTALL_METAINFODIR
       >     KDE_INSTALL_MIMEDIR
       >     KDE_INSTALL_PLUGINDIR
       >     KDE_INSTALL_QMLDIR
       >     KDE_INSTALL_QTPLUGINDIR
       >     KDE_INSTALL_SBINDIR
       >     KDE_INSTALL_SOUNDDIR
       >     KDE_INSTALL_SYSCONFDIR
       >     KDE_INSTALL_TEMPLATEDIR
       >     KDE_INSTALL_WALLPAPERDIR
       >
       > 
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run:
         nix log /nix/store/0qy4sypfpw5bllzd3kqfwqvn1bchk84n-fcitx5-qt6-5.1.10.drv
error: Cannot build '/nix/store/kzrcrdb0p6vh9zl891lv531csxi39ix5-fcitx5-with-addons-5.1.14.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vh7kw9ljiwy7ys8y17qlmxmagb3nawb5-fcitx5-with-addons-5.1.14
error: Cannot build '/nix/store/szvnfp3qqhf320bb6l1q3xy4gkgvcmm9-set-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j7slzgd0pyilzc6ah53aabj25fd37dzn-set-environment
error: Cannot build '/nix/store/16435851lzbwndc4wj5m8brz47y7n743-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nnjglpvfdqkdpwk45zilp27y7cf2l902-system-path
error: Cannot build '/nix/store/l3bskci60qc23hgvg7vcv2a8pnnx0kqf-nixos-system-nixos-25.11.20251022.01f116e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k0hb07hig55r8anibxccgz1zqlz8xk75-nixos-system-nixos-25.11.20251022.01f116e
error: Cannot build '/nix/store/9rnbwva5mvzkk7kh6f4lfiz5355sidjm-nixos-vm.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8pv3lh5w5kbzcv1jvkl5q875k3jdx664-nixos-vm
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`

### Notify maintainers

@Vonfry 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455577
