From: "quotejericho" <quotejericho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: portmaster: Split Tunnel Issues
Date: Sat, 15 Aug 2026 23:15:00 +0000
Message-ID: <553152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553152
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hello!

Firstly thank you to those who brought portmaster over to nixOS its something I was wanting for a long time!

The bug is that currently whenever I try to play an online game launched by steam (only tested games that use proton if that's worth considering), the application will be 'half-tunneled', meaning some parts of the game and the Steam overlay in its entirety will tunnel correctly, but rest will instead be unable to connect at all, causing connectivity issues.


Thank you for reading 🙇‍♀️ 

### Steps to reproduce

1. Use Portmaster with or without iVPN.
2. Launch Steam with it set to use the split tunnel beforehand.
3. Launch an online game.
4. The game will seem to be connected but will not be able to actually connect to any games. (Example. opening Deadlock, a game made by Valve, will be unable to queue until i turn the split tunnel module off).

### Expected behaviour

All processes created by the allowed app(s) would use the split-tunnel. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Note: The VPN used is iVPN

Things I have tried:
- Turning off the VPN and enabling split tunnel (doesn't work)
- Turning on the VPN and enabling split tunnel (doesn't work)
- Turning on the VPN and disabling split tunnel (does work, but the game is unable to connect as its using a VPN)
- Turning off the VPN and disabling split tunnel (does work)
- Writing in a configuration manually after facing the issue rather than using the UI (IMPORTANT: Claude was used to assist in creating this).


```
{ ... }:
{
  flake.nixosModules.portmaster =
    {pkgs, ... }:
    {
      # Fixes freezing
      environment.variables.WEBKIT_DISABLE_DMABUF_RENDERER = "1";

      services.portmaster = {
        enable = true;

        profiles = {
          exceptions = {
            name = "Exceptions";
            packages = [
              {
                package = pkgs.steam;
                wrapped = true;
                strictHead = true;
                strictLast = false;
              }
              {
                package = pkgs.vivaldi;
                wrapped = true;
                strictHead = true;
                strictLast = false;
              }
              {
                package = pkgs.vesktop;
                wrapped = true;
                strictHead = true;
                strictLast = false;
              }
            ];

            fingerprints = [
              {
                type = "path";
                operation = "prefix";
                value = "/home/silk/.local/share/Steam/steamapps/common/";
              }
              {
                type = "path";
                operation = "prefix";
                value = "/home/silk/.local/share/Steam/steamapps/compatdata/";
              }
              {
                type = "path";
                operation = "prefix";
                value = "/home/silk/.local/share/Steam/compatibilitytools.d/";
              }
            ];
            settings = {
              "splittun/use" = true;
            };
          };
        };

        settings = {
          "core/expertiseLevel" = "user";

          "dns/nameservers" = [
            "dot://dns.quad9.net?ip=9.9.9.9&name=Quad9&blockedif=empty"
            "dot://dns.quad9.net?ip=149.112.112.112&name=Quad9&blockedif=empty"
          ];

          "filter/blockInbound" = true;

          "splittun/enable" = true;
          "splittun/networkInterface" = "eno1";
          "splittun/use" = true;
        };
      };
    };
}
```


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8-zen1, NixOS, 26.11 (Zokor), 26.11.20260813.0e251e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/silk/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/silk/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/silk/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/silk/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/silk/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/x15b0ykc29vpllra7s7vz20li7bbwbkw-lix-2.95.2/share`
 - nixpkgs: `/nix/store/31w94yhfpllma9jnlgavjkzsfs548ijx-source`

### Notify maintainers

@WitteShadovv @nyabinary 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553152
