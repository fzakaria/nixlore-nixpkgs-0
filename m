From: "mlaga97" <mlaga97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/image/repart: nix-store closure manifest not added to output image, resulting in home-manager activation failure
Date: Fri, 10 Apr 2026 20:18:21 +0000
Message-ID: <508743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508743
X-GitHub-Login: mlaga97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Related:
https://discourse.nixos.org/t/home-manager-don-t-know-how-to-build-these-paths-using-systemd-repart-image/37313
https://github.com/nix-community/home-manager/issues/6638

Systemd repart images do not contain the necessary manifest or systemd unit for loading that manifest on boot like the other image builders do, causing home-manager (and likely other things) to fail to run.

Workaround:
```nix
{
  systemd.services.register-nix-paths = {
    description = "Register Nix Store Paths";
    unitConfig = {
      DefaultDependencies = false;
      ConditionPathExists = "/nix/store/nix-path-registration";
    };
    wantedBy = [ "sysinit.target" ];
    before = [
      "sysinit.target"
      "shutdown.target"
      "nix-daemon.socket"
      "nix-daemon.service"
    ];
    after = [ "local-fs.target" ];
    conflicts = [ "shutdown.target" ];
    restartIfChanged = false;
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      ${lib.getExe' config.nix.package.out "nix-store"} --load-db < /nix/store/nix-path-registration
      rm /nix-path-registration

      # nixos-rebuild also requires a "system" profile
      ${lib.getExe' config.nix.package.out "nix-env"} -p /nix/var/nix/profiles/system --set /run/current-system
    '';
  };

  image.repart."10-root" = let
    storePaths = [ config.system.build.topLevel ];
    closureInfo = pkgs.buildPackages.closureInfo {
      rootPaths = storePaths;
    };
  in {
    inherit storePaths;
    contents."/nix/store/nix-path-registration".source = "${closureInfo}/registration";
  }
}
```
### Steps to reproduce

1. Create image.repart configuration with home-manager included as a module
2. Boot into resulting image
3. See that home-manager activation service fails due to not knowing how to build a derivation which is already present in the store.

### Expected behaviour

Nix store metadata db in systemd-repart image should be prepopulated on boot by loading a pre-generated closure manifest to reach parity with other image types for home-manager support.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

make-squashfs, make-system-tarball, make-btrfs-fs, proxmox-lxc, lxc-container, make-ext4-fs, netboot, sd-image, iso-image, docker-container, and make-iso9660-image all copy the `${closureInfo}/registration` manifest into the output image either to `/nix-path-registration` or `/nix/store/nix-path-registration` and create a systemd unit, `register-nix-paths`, to load it on boot.

Since the home-manager activation service runs `nix-store --realise` on the derivation that is copied in from the closure, it fails due to nix being unaware of how to proceed despite the derivation already being "done". This issue doesn't exist in the other image types and is resolved by explicitly adding the manifest to `image.repart.partitions.${nix-store-partition}.contents` as well as the associated systemd unit from `iso-image`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20251228.9ef2612`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/xhgq6c23wj99i1yb77vjb12i95dkbf30-source`

### Notify maintainers

@nikstur @willibutz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/508743
