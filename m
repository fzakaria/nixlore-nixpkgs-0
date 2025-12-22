From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/programs.steam: xpadneo needs SDL_JOYSTICK_HIDAPI=0
Date: Mon, 22 Dec 2025 21:52:23 +0000
Message-ID: <473420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473420
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Steam doesn't see bluetooth xbox one S controller axes when jstest does due to SDL2 mappings. See [xpadneo README](https://github.com/atar-axis/xpadneo?tab=readme-ov-file#sdl2-228-compatibility)

### Steps to reproduce

Obtain xbox one s wireless controller and motherboard with MT7922 wireless chipset. Configure NixOS:

```
programs.steam.enable = true;
hardware.xpadneo.enable = true;
hardware.bluetooth.enable = true;
hardware.bluetooth.powerOnBoot = true;
hardware.steam-hardware.enable = true;
```

Pair the controller. `nix-shell -p jstest-gtk` and `jstest-gtk`, click properties, wiggle the controller, the axes move. Open Steam, test inputs in controller settings, wiggle the controller, the axes don't move. Steam Input isn't relevant here but keep it off for Xbox controllers

### Expected behaviour

With xpadneo installed, Steam should recognize paired controller inputs out of the box

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Running steam from CLI after running `export SDL_JOYSTICK_HIDAPI=0` works around the issue. Quoting the xpadneo recommended steps:
> If SDL2 uses hidraw, mappings will be wrong, export SDL_JOYSTICK_HIDAPI=0 in your profile or find which software enabled hidraw device access to all drivers

I guess Steam uses hidraw. I don't know if that's new development.The controller I have is 045E:0B13, so it's not covered by the [steam-hardware udev rules](https://github.com/ValveSoftware/steam-devices/blob/master/60-steam-input.rules) the nixos config snippet installs. 

```
$ nix-shell -p SDL2 --run "sdl2-config --version"
2.32.58
```

I don't know who should do what to resolve this. Should we set that env var for Steam across the board? Or does it break other controllers? Is all this caused by Steam doing unusual things with SDL2? Should we ask Valve to please fix? Do we tell other distributions to be aware of this (arch wiki)?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 26.05 (Yarara), 26.05.20251218.c6245e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos, nixos-23.05-23.05"`
 - channels(emil): `""`
 - nixpkgs: `/nix/store/24b29jfv23y9mh5ib7a5yljcgm0n65kw-source`

### Notify maintainers

@Atemu  @K900  @mkg20001 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473420
