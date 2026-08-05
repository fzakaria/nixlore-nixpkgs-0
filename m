From: "MrSn0wy" <MrSn0wy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tauon: missing libayatana-appindicator
Date: Wed, 05 Aug 2026 13:56:10 +0000
Message-ID: <549538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549538
X-GitHub-Login: MrSn0wy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hello!

Whenever I enable the tray indicator, tauon crashes with the following error:
```bash
  File "/nix/store/6k6ch5qwhsphadkp6abhc8zaqf0m8ng3-tauon-11.1.1/bin/.tauon-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/6k6ch5qwhsphadkp6abhc8zaqf0m8ng3-tauon-11.1.1/lib/python3.14/site-packages/tauon/__main__.py", line 133, in main
    t_main(holder)
    ~~~~~~^^^^^^^^
  File "/nix/store/6k6ch5qwhsphadkp6abhc8zaqf0m8ng3-tauon-11.1.1/lib/python3.14/site-packages/tauon/t_modules/t_main.py", line 55076, in main
    tauon.init_sdl_tray()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/6k6ch5qwhsphadkp6abhc8zaqf0m8ng3-tauon-11.1.1/lib/python3.14/site-packages/tauon/t_modules/t_main.py", line 6957, in init_sdl_tray
    raise RuntimeError(f"SDL_CreateTray failed: {sdl3.SDL_GetError().decode()}")
RuntimeError: SDL_CreateTray failed: Could not load AppIndicator libraries
snowy@snowflake ~ [1]> 
```
I looked at [tauon's build workflow](https://github.com/Taiko2k/Tauon/blob/7463d9cd6629601b5ebd32977f3fc67a81e7859d/.github/workflows/build_and_release.yaml#L38) and saw that the tauon package is missing the runtime dependency `libayatana-appindicator`. So I added a nix overlay like this:
```nix
  nixpkgs.overlays = [
    (final: prev: {
      tauon = prev.tauon.overrideAttrs
        (oldAttrs: {
          makeWrapperArgs = oldAttrs.makeWrapperArgs ++ [
            "--prefix LD_LIBRARY_PATH : ${final.lib.makeLibraryPath [ final.libayatana-appindicator ]}"
          ];
        });
    })
  ];
```
Adding `libayatana-appindicator` to the `LD_LIBRARY_PATH` fixes the issue and makes the tray work correctly.

### Steps to reproduce

Go into tauon and navigate to  `settings` > `View` > `Tray` and enable `Show icon in system tray`. Then it will crash.

### Expected behaviour

It doesn't crash.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.5-cachyos, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /mnt/SnowData/snowy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/mnt/SnowData/snowy/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/mnt/SnowData/snowy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/mnt/SnowData/snowy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/snowy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/5ya3c920ir8mpc806wi8grs0jhxd6r10-lix-2.96.0-pre-20260408_bc9fb560ac2d/share`
 - nixpkgs: `/nix/store/4h7fm4n2vbchkp1zpcw22z431946v384-lj0fr41wwbrx2mwq2378jg8qrns7b93d-source`

### Notify maintainers

@jansol @alfarelcynthesis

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
GitHub: https://github.com/NixOS/nixpkgs/issues/549538
