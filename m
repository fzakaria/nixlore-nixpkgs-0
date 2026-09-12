From: "tomalexander" <tomalexander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/isoImage: Kernel update to 6.18.46 broke mounting of ISO during boot
Date: Sat, 12 Sep 2026 02:42:16 +0000
Message-ID: <562454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562454
X-GitHub-Login: tomalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Ever since cac0c1ef61ab13dc82e5368e34de132a74336d79 , building an ISO and booting it results in a timeout waiting for `/dev/disk/by-label/nixos-26.11-x86_64`.

### Steps to reproduce

With the below `flake.nix` run: `nix build .#nixosConfigurations.foo.config.system.build.isoImage`
```nix
{
  description = "My system configuration";

  inputs = {
    # Working
    # nixpkgs.url = "github:NixOS/nixpkgs/5e67bd9257b3cbef1800ced7a03de66c5ae4abf3";

    # Not working
    nixpkgs.url = "github:NixOS/nixpkgs/cac0c1ef61ab13dc82e5368e34de132a74336d79";
  };

  outputs =
    {
      self,
      nixpkgs,
      ...
    }:
    {
      nixosConfigurations = {
        foo = nixpkgs.lib.nixosSystem {
          modules = [
            "${nixpkgs}/nixos/modules/installer/cd-dvd/iso-image.nix"
            {
              config = {
                nixpkgs.hostPlatform.system = "x86_64-linux";
                system.stateVersion = "26.11";

                isoImage.makeEfiBootable = true;
                isoImage.makeUsbBootable = true;
              };
            }
          ];
        };
      };
    };
}
```
Then boot the ISO that was built. Personally, I'm launching it in FreeBSD's bhyve hypervisor.

If you swap `nixpkgs.url` to one commit earlier (5e67bd9257b3cbef1800ced7a03de66c5ae4abf3) then everything works fine.

### Expected behaviour

The ISO should boot to a login prompt.

### Screenshots

https://github.com/user-attachments/assets/8ca13e67-2b70-4ecb-898a-ea08daafb919

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260823.56c02bc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/z4wkdlk69gck09s64a8ghpn6h7bxhkyy-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562454
