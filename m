From: "sim-random" <sim-random@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/desktop-managers/gnome: glitches since upgrade to Gnome 50
Date: Tue, 02 Jun 2026 10:50:50 +0000
Message-ID: <527086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527086
X-GitHub-Login: sim-random
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Since the upgrade to NixOS 26.05 and the switch to Gnome 50, I experience glitches in multiple places of the Gnome desktop.
Not all applications are affected (tor browser, thunderbird, terminal, gnome settings and others are not glitched).

I tried setting `GSK_RENDERER=gl` as suggested in https://github.com/NixOS/nixpkgs/issues/463220#issuecomment-3553895856 with no luck.

I suspected a graphics driver issue, but the driver is the same (`i915`) in both the NixOS25.11 generations (where no glitch occur) and in 26.05 (where glitches occur). The GPU is Intel HD Graphics 3000. The output of `lshw -c video`:
```
  *-display
       product: i915drmfb
       physical id: 2
       bus info: pci@0000:00:02.0
       logical name: /dev/fb0
       version: 09
       width: 64 bits
       clock: 33MHz
       capabilities: bus_master cap_list rom fb
       configuration: depth=32 driver=i915 latency=0 resolution=1920,1080
       resources: irq:27 memory:f0000000-f03fffff memory:e0000000-efffffff ioport:6000(size=64) memory:c0000-dffff
```
### Steps to reproduce

The nix configuration for gnome:
```
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  services.xserver.xkb.layout = "fr";
  # Disable gnome ssh agent.
  services.gnome.gcr-ssh-agent.enable = false;
  # Remove some bloat from gnome.
  environment.gnome.excludePackages = (with pkgs; [
    gnome-tour
    gnome-maps
    gnome-music
    gnome-weather
    gnome-contacts
    gnome-connections
    gnome-logs
    gnome-calculator
    snapshot
    decibels
    showtime
    yelp
    # Games.
    atomix
    epiphany
    geary
    hitori
    iagno
    tali
    totem
  ]);
  home-manager.users."user" = {
      dconf = {
        enable = true;
        settings = {
          "org/gnome/desktop/interface" = {
            color-scheme = "prefer-dark";
            enable-hot-corners = false;
          };
          # Add a custom key binding to open terminal.
          "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
            name = "terminal";
            command = "${pkgs.gnome-console}/bin/kgx";
            binding = "<Control><Alt>t";
          };
          "org/gnome/settings-daemon/plugins/media-keys".custom-keybindings = [
            "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
          ];
          # Enable gnome extensions.
          "org/gnome/shell" = {
            disabled-extensions = [];
            enabled-extensions = [
              "appindicatorsupport@rgcjonas.gmail.com"
              "Resource_Monitor@Ory0n"
            ];
          };
  };
```
### Expected behaviour

No glitch

### Screenshots

The gnome desktop background (vertical lines are glitch):
https://github.com/user-attachments/assets/c6b223a7-b0d9-4e3f-b45b-2864cba0e0c0
The preview of a tor browser window after hitting the "Windows key":
https://github.com/user-attachments/assets/8dc243ff-d978-4d9f-8aaa-1f32dd7be39f
A sample of Element-desktop (the rest of the window is glitched in a similar way):
https://github.com/user-attachments/assets/aae79e78-2741-4579-b426-f387329f6024

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/6jw52bmf68qfpcyxhyh9gb1avir5x7s3-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - nixpkgs: `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`

### Notify maintainers

@bobby285271
@dasj19
@hedning
@jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527086
