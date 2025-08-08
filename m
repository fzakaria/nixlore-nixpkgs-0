From: "0xCCF4" <0xCCF4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wg-quick: Configuration validation
Date: Fri, 08 Aug 2025 10:39:02 +0000
Message-ID: <431978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431978
X-GitHub-Login: 0xCCF4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The current behavior, when configuring a wg-quick network, is that all config options under `networking.wg-quick.interfaces.<name>` are copied into the final WireGuard config without validation.

When storing, for example, the public key of a peer in a separate file, reading it to
```nix
peers = [{
  publicKey = readFile ./somekeyfile.pub
}];
```
The value of `publicKey` is directly passed to the wg-quick config file, like this (postUp.sh):
```
wg set wgTest peer <pubkey> preshared-key <(cat ...)
```
A problem arises now if the public key has an appended newline (or something else), since directly copied to the config file, the command becomes broken:
```
wg set wgTest peer <pubkey
  > preshared-key <(cat ...)
 ---> cmd preshared-key not found
```
`preshared-key` is executed as a command.

This might be abused by appending further commands, not transparently listed in the Nix config. Since the whole configuration should be trusted in the first place, I believe that this is not an inherent security problem @mweinelt ?

### Steps to reproduce
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    { self
    , nixpkgs
    , ...
    }@inputs: with builtins;
      {
        nixosConfigurations.default = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ({pkgs, ...}: {
                config.boot = {
                    loader.grub.devices =  ["nodev" ];
                };

                config.fileSystems."/" = {
                    device = "/somedisk";
                    fsType = "ext4";
                };

                config.networking.wg-quick.interfaces.wgTest = {
                    privateKeyFile = "/tmp/abc";
                    listenPort = 51820;
                    peers = [
                        {
                            publicKey = ''rLKDvckbEp0kCAkuG2LBZsvag8b8MPxSgLvwg9A6AH0=
[Peer]
SOMETHING
                                '';
                            presharedKeyFile = readFile (pkgs.writeText "publicKey.pub" ''rLKDvckbEp0kCAkuG2LBZsvag8b8MPxSgLvwg9A6AH0= || true
                                ${pkgs.uutils-coreutils-noprefix}/bin/id > /tmp/id1.txt
                                '');
                            allowedIPs = [];
                        }
                    ];
                };
            })
          ];
        };
      };
}
```
```
nixos-rebuild build --flake .#default
cat result/etc/systemd/system/wg-quick-wgTest.service
cat [the ExecStart script]
cat [the wireguard configuration]
# See the appended config using the `publicKey` var
cat [the post up script]
# See the created script file
# 
```
### Expected behaviour

When generating secrets automatically, the provided config values should be checked for validity. e.g., when the public key contains a newline, an eval error should be raised.  The same applies to all config values of wg-quick. Below, I provided a NixOS config to reproduce.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

Instead, I provide the `flake.lock` file:
```
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1754498491,
        "narHash": "sha256-erbiH2agUTD0Z30xcVSFcDHzkRvkRXOQ3lb887bcVrs=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "c2ae88e026f9525daf89587f3cbee584b92b6134",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
### Notify maintainers

I was unable to find a maintainer reference for the nixos wg-quick module, there I notified the maintainers of the wg-quick derivation

@zx2c4 @globin @Ma27 @d-xo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431978
