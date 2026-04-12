From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] spoutwire: init at 0.4.5, pipedflow: init at 0.3.2
Date: Sun, 12 Apr 2026 15:34:30 +0000
Message-ID: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds the following packages by @tasokait to nixpkgs:

- spoutwire ([GitHub tasokait/spout2pw](https://github.com/tasokait/spout2pw))
- pipedflow ([GitHub tasokait/obs-pwvideo](https://github.com/tasokait/obs-pwvideo))

Note that both projects are forks of @hoshinolina's projects, which are no longer maintained (see discussion of this PR for details).

These packages can be used together to stream a video from a Windows game or application directly to OBS Studio by using [spout](https://spout.zeal.co/).
For example it can be used to transfer a video stream from [VNyan](https://suvidriel.itch.io/vnyan) and [VTube Studio](https://denchisoft.com/) ([VTuber](https://en.wikipedia.org/wiki/VTuber) software) directly to OBS Studio with a transparent background!
Using regular screen capture (instead of these packages) can not capture the application without the background.

## Wine/Proton versions

Note that `spoutwire` in version `0.4.5` runs on almost any wine 11 and/or proton 11 versions.
See [spout2pw release notes for version 0.4.5](https://github.com/tasokait/spout2pw/releases/tag/v0.4.5).

I am using `pkgs.proton-ge-bin` to test on Steam and `PROTONPATH=pkgs.proton-ge-bin.src` to test using `umu-launcher`.

## Manual tests

I tested the following configurations:

|     OBS Studio through → | home-manager |  flatpak  |
|---:|---|---|
| VNyan through umu-launcher | :x: | :x: |
| VNyan through Steam  | :x:    | :x:  |
| VTube Studio through Steam  | :x: | :x:  |

My setups were as follows:

### OBS Studio through home-manager

> This section is out-of-date and will be updated by @liquidnya at a later time.

I installed OBS through [home-manager](https://nix-community.github.io/home-manager/) like this:
```nix
{ pkgs, ... }:
{
  programs.obs-studio = {
    enable = true;
    plugins = with pkgs.obs-studio-plugins; [
      obs-pwvideo
    ];
  };
}
```
To run OBS I used:
```bash
obs
```
### OBS Studio through flatpak

> This section is out-of-date and will be updated by @liquidnya at a later time.

I installed flatpak using:
```nix
{
  services.flatpak.enable = true;
}
```
Then I run the following commands to install OBS Studio:
```bash
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install flathub com.obsproject.Studio
flatpak install com.obsproject.Studio.Plugin.OBSPWVideo
```
To run OBS I used:
```bash
flatpak run com.obsproject.Studio
```
### Windows applications using spout2pw

> This section is out-of-date and will be updated by @liquidnya at a later time.

I installed spout2pw through [home-manager](https://nix-community.github.io/home-manager/) using:
```nix
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    spout2pw
  ];
}
```
I installed steam by using `programs.steam`:
```nix
{
  pkgs,
  ...
}:
{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
    localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
    extraPackages = [
      pkgs.jdk
      pkgs.usbutils
    ];
    extraCompatPackages = [
      # spout2pw 0.3.0 is compatible with GE-Proton11-1
      (pkgs.proton-ge-bin.overrideAttrs {
        toolName = "GE-Proton11-1";
        steamDisplayName = "GE-Proton11-1-spout2pw";
        version = "GE-Proton11-1";
        src = pkgs.fetchzip {
          url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/GE-Proton11-1/GE-Proton11-1.tar.gz";
          hash = "sha256-I7SSvzQQ/NqdvwjpJ9IFFtAaTS+rgHUyXx0us1vIOnw=";
        };
      })
    ];
    package = pkgs.steam.override {
      extraEnv = {
        # TODO: whenever steam supports wayland, then figure out a different solution
        #       probably by setting QT_QPA_PLATFORM=wayland or QT_QPA_PLATFORM=wayland;xcb or QT_QPA_PLATFORM=xcb;wayland instead
        #       also make sure that some games need QT_QPA_PLATFORM=xcb
        QT_QPA_PLATFORM = "xcb";
      };
    };
  };
  
  programs.java.enable = true;
  programs.java.package = pkgs.javaPackages.compiler.temurin-bin.jdk-25;
}
```
### VNyan through umu-launcher

> This section is out-of-date and will be updated by @liquidnya at a later time.

I used:
```bash
nix shell nixpkgs#umu-launcher
export GAMEID=vnyan
export PROTONPATH=$(nix build --no-link --print-out-paths --impure --expr 'with import <nixpkgs> {}; fetchzip { url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/GE-Proton11-1/GE-Proton11-1.tar.gz"; hash = "sha256-I7SSvzQQ/NqdvwjpJ9IFFtAaTS+rgHUyXx0us1vIOnw="; }')
spout2pw -quiet umu-run "/path/to/vnyan-1.6.8b/VNyan.exe" -portable -p test-profile
```
### VNyan through Steam

I added VNyan as an external application and then used `GE-Proton11-1-spout2pw` as the compatibility tool in steam and used `spout2pw %command% -portable -p test-profile` as the launch options.

### VTube Studio through Steam

I installed VTube Studio on steam and then used `GE-Proton11-1-spout2pw` as the compatibility tool in steam and and used the following launch options: `spout2pw %command%`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509289
base-commit: 218bdee7ef0f26f51ec081e697197026cef77082
