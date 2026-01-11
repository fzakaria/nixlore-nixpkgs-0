From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wpa_supplicant: unable to set PSKs with sops in addition to networkmanager
Date: Sun, 11 Jan 2026 14:39:05 +0000
Message-ID: <479042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479042
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Previously, I was able to set networks through `networking.wireless.networks.<...>.pskRaw = "ext:...";` and `networking.wireless.secretsFile`, while also having NetworkNanager enabled. NixOS would simply enable NetworkManager, and configure wpa_supplicant as its wireless backend. wpa_supplicant in turn would, when preconfigured with an applicable PSK, automatically authenticate to a wireless network if it was available. NetworkManager would just accept this and everything was fine.

As of 26.05 ([breaking announcement](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/116?u=dtomvan)), this is no longer the case. I get `You can not use networking.networkmanager with networking.wireless.networks. Except if you mark some interfaces as <literal>unmanaged</literal> by NetworkManager.`.

Why would I want to configure my system this way?
- I am using KDE Plasma, which uses NetworkManager for its networking backend in the system settings and in the system tray
- On my laptop, I want to be able to additionally configure other networks occasionally through Plasma

But I don't see a way to do it as of 26.05... if there is it should probably be documented under an option like [networking.wireless.userControlled](https://search.nixos.org/options?channel=unstable&show=networking.wireless.userControlled&query=networking.wireless), where a similar laptop usecase is already discussed.

I'm sorry in advance if this is structured too much like a support request, but I think a bit of functionality was accidentally lost when the hardening of `wpa_supplicant` was introduced...

### Steps to reproduce
```ShellSession
$ cd $(mktemp -d)
$ nixos-generate-config --dir .
$ # <write a minimal sops.yaml and copy over wifi-passwords.secret>
$ cat configuration.nix
{ config, ... }:
{
  imports = [
    ./hardware-configuration.nix
    <sops-nix/modules/sops>
  ];

  sops = {
    defaultSopsFile = ./sops.yaml;
    age.sshKeyPaths = [ "/home/alice/.ssh/id_ed25519" ];
    secrets.wifi-passwords = {
      mode = "0440";
      sopsFile = ./wifi-passwords.secret;
      format = "binary";
      owner = "wpa_supplicant";
      group = "wpa_supplicant";
    };
  };

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
    wireless = {
      allowAuxiliaryImperativeNetworks = true;
      userControlled = true;
      secretsFile = config.sops.secrets.wifi-passwords.path;
      networks = {
        myssid.pskRaw = "ext:psk_myssid";
      };
    };
  };

  users.users.alice = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "wpa_supplicant"
    ];
  };

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  services.openssh.enable = true; # used by sops to decrypt the secrets

  system.stateVersion = "26.05";
}
$ nix-build /nix/store/bgp6cqzszs95fdsrjsl6gpy540rjrac9-source/nixos -A system -I nixos-config=$(pwd)/configuration.nix -I sops-nix=/nix/store/b2vj6jx67p5bvlkrl7phbk5bvhw7v0h9-source
<logs pasted below>
```
Inputs are `inputs.nixpkgs.outPath` and `inputs.sops.outPath` from my system flake. Relevant bits of `nix flake metadata`:
```
nixpkgs: https://releases.nixos.org/nixos/unstable/nixos-26.05pre924538.3497aa5c9457/nixexprs.tar.xz?narHash=sha256-8bW3q88CEg2u4hSP66Vf4lpbLonHz7hqDNBMcCY7E9U%3D (2026-01-08 17:13:37)
sops: github:Mic92/sops-nix/94f9cbd20f680ebb2ad6cdf39da97cbcfaedf004?narHash=sha256-HdnXWQsA1EI27IJlaENUEEug58trUrh6%2BMT0cFiDHmY%3D (2026-01-11 04:07:51)
```
### Expected behaviour

The build should succeed with no failed assertions (and in theory, when booting into this system, the network I have configured should work with networkmanager, but I can't test that if I have problems with even building the config)

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'head' builtin
         at /nix/store/bgp6cqzszs95fdsrjsl6gpy540rjrac9-source/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else

       … while evaluating the attribute 'value'
         at /nix/store/bgp6cqzszs95fdsrjsl6gpy540rjrac9-source/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/bgp6cqzszs95fdsrjsl6gpy540rjrac9-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - You can not use networking.networkmanager with networking.wireless.networks.
       Except if you mark some interfaces as <literal>unmanaged</literal> by NetworkManager.
```
### Additional context

Relevant module code:

https://github.com/NixOS/nixpkgs/blob/7871403fdcf2f0d9c6de620cd6e4d6ed08e82146/nixos/modules/services/networking/networkmanager.nix#L540-L548

PR that introduced this breaking change: https://github.com/NixOS/nixpkgs/pull/427528

`nix flake check` output in my dotfiles repo: https://github.com/dtomvan/puntbestanden/actions/runs/20896788240/job/60036607734

Suggestion: we could expand the condition in the above assertion with `|| config.networking.wireless.allowAuxiliaryImperativeNetworks`? If that technically makes sense. I haven't read into the nitty-gritty of the PR that introduced this change yet.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.20251220.b3aad46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/n2f3nxvadkrf5q2rqn3wrpa5zbbki07p-source`

### Notify maintainers

@NixOS/freedesktop @frontear @rnhmjoj

(also pinged networkmanager maintainers, I'm sorry if that was excessive)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479042
