From: "ph4n70m-nuk3r" <ph4n70m-nuk3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/config: networking.resolvconf.enable default not ideal for WSL2 users.
Date: Tue, 05 May 2026 13:43:32 +0000
Message-ID: <516868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516868
X-GitHub-Login: ph4n70m-nuk3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hi, not a serious issue at all, I just wanted to flag that the recent change below is not a good default for NixOS WSL2 distro users:
https://github.com/NixOS/nixpkgs/blame/nixos-unstable/nixos/modules/config/resolvconf.nix#L72

It's easy enough to work around by adding `networking.resolvconf.enable = false;` to `/etc/nixos/configuration.nix`, but as most users will use [wsl.wslConf.network.generateResolvConf](https://nix-community.github.io/NixOS-WSL/options.html#wslwslconfnetworkgenerateresolvconf) it means they will always need to override this.

You may or may not care about this, I just thought I'd highlight it so that you are aware.

Thank you

### Steps to reproduce

# Repro below is for Windows OS (as it's impacting WSL2), not sure ifanything else is impacted by this.

- [Install WSL](https://learn.microsoft.com/en-us/windows/wsl/install) if not already installed.

- [Install NixOS 25.11 wsl2 distribution](https://github.com/nix-community/NixOS-WSL/blob/main/README.md).

- Run the distro.

- Create `/etc/nixos/configuration.nix` file:
```nix
{ config, lib, pkgs, ... }:
{
    system.stateVersion = "25.11";
    wsl = {
        enable = true;
        defaultUser = "nixos";
        wslConf = {
            network = {
                generateResolvConf = true;
            };
        };
    };
    users = {
        users = {
            nixos = {
                isNormalUser = true;
            };
        };
    };
    environment = {
        systemPackages = with pkgs; [
            home-manager
            bash
        ];
    };
}
```
- Create `/etc/nixos/flake.nix` file:
```nix
{
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
        home-manager.url = "github:nix-community/home-manager";
        ## Release version corresponds to system state version. ##
        nixos-wsl.url = "github:nix-community/NixOS-WSL/release-25.11";
        };
    };
    outputs = { self, nixpkgs, nixos-wsl, home-manager, ... }: {
        nixosConfigurations = {
            nixos = nixpkgs.lib.nixosSystem {
                system = "x86_64-linux";
                modules = [
                    ./configuration.nix
                    nixos-wsl.nixosModules.wsl
                    home-manager.nixosModules.home-manager
                    {
                        home-manager = {
                            useGlobalPkgs = true;
                            useUserPackages = true;
                            users.nixos = {
                                # The state version is required and should stay at the version you originally installed.
                                home.stateVersion = "25.11";
                                programs = {
                                    bash = {
                                        enable = true;
                                    };
                                };
                            };
                        };
                    }
                ];
            };
        };
    };
}
```
- Run command to update flake lock:
```shell
sudo  nix \
    --extra-experimental-features 'nix-command' \
    --extra-experimental-features 'flakes' \
    flake \
    update \
    --flake '/etc/nixos'
```
- Run command to rebuild system:
```shell
sudo  nixos-rebuild  switch  --flake '/etc/nixos'
```
### Expected behaviour

System is rebuilt as expected and desired, with `/etc/resolv.conf` file generated successfully.

### Screenshots

_No response_

### Relevant log output
```console
building the system configuration...
error:
       … while calling the 'head' builtin
         at «https://<REDACTED>/NixOS/nixpkgs/tarball/nixos-unstable?narHash=sha256-Ad49moKWeXtKBJNy2ebiTQUEgdLyvGmTeykAQ9xM%2BZ4%3D»/lib/attrsets.nix:1712:13:
         1711|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1712|             head values
             |             ^
         1713|           else

       … while evaluating the attribute 'value'
         at «https://<REDACTED>/NixOS/nixpkgs/tarball/nixos-unstable?narHash=sha256-Ad49moKWeXtKBJNy2ebiTQUEgdLyvGmTeykAQ9xM%2BZ4%3D»/lib/modules.nix:1166:7:
         1165|     // {
         1166|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1167|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source/nixos/modules/system/activation/top-level.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error:
       Failed assertions:
       - networking.resolvconf.enable is true but environment.etc."resolv.conf"
       is also set. Set networking.resolvconf.enable = false if another
       service manages /etc/resolv.conf.
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos/#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05.20260430.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@m1cr0man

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516868
