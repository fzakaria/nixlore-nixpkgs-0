From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi: when uaing a VPN vivaldi appears to require a build dependency on a font served by a site that blocks or limits VPNs
Date: Thu, 26 Nov 2026 03:44:08 +0000
Message-ID: <593420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593420
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When building vivaldi-stable_8.3.4191.35 while connected to a VPN (nord VPN in my case) I get the following error output

```
vivaldi-stable_8.3.4191.35> trying https://downloads.vivaldi.com/stable/vivaldi-stable_8.3.4191.35-1_amd64.deb
source> trying https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/Symbola.zip
vivaldi-stable_8.3.4191.35>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
vivaldi-stable_8.3.4191.35>                                  Dload  Upload  Total   Spent   Left   Speed
source>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
source>                                  Dload  Upload  Total   Spent   Left   Speed
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 429
source> Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.
vivaldi-stable_8.3.4191.35>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 429
source> Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.
vivaldi-stable_8.3.4191.35>   0 136.7M   0  1.35M   0      0  1.16M      0   01:57   00:01   01:56  1.35M
vivaldi-stable_8.3.4191.35>   3 136.7M   3  4.15M   0      0  1.91M      0   01:11   00:02   01:09  2.07M
vivaldi-stable_8.3.4191.35>   4 136.7M   4  6.15M   0      0  1.94M      0   01:10   00:03   01:07  2.04M
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 429
source> Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.
vivaldi-stable_8.3.4191.35>   5 136.7M   5  7.85M   0      0  1.88M      0   01:12   00:04   01:08  1.96M
vivaldi-stable_8.3.4191.35>   8 136.7M   8 11.18M   0      0  2.16M      0   01:03   00:05   00:58  2.23M
vivaldi-stable_8.3.4191.35>  10 136.7M  10 13.94M   0      0  2.25M      0   01:00   00:06   00:54  2.50M
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 429
source> error: cannot download source from any mirror
error: builder for '/nix/store/wm4zfn9dnd5q0rv9k135p4l2id7a0xar-source.drv' failed with exit code 1;
       last 20 log lines:
       >
       > trying https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/Symbola.zip
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 429
       > Warning: Problem : HTTP error. Retrying in 1 second. 3 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 429
       > Warning: Problem : HTTP error. Retrying in 2 seconds. 2 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 429
       > Warning: Problem : HTTP error. Retrying in 4 seconds. 1 retry left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 429
       > error: cannot download source from any mirror
       For full logs, run:
               nix log /nix/store/wm4zfn9dnd5q0rv9k135p4l2id7a0xar-source.drv
error: 1 dependencies of derivation '/nix/store/5rjjpmcpynllqjgbdlc3n45n3xhd54dk-symbola-13.00.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j8aa3avr0p802c2qyxlwp4xvhcfw0350-X11-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rm88vw7w7w4v3qy8bz3c2r4dh8y0fmxf-fc-00-nixos-cache.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0p9p6ylg29zrcrafa69dcqws8ba6pdpg-font-dirs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1a88mn0asmspgfay0hzksdvvhbhdaj57-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rn61fkr034jvva7jh7ps77x8yksqz5sm-X11-fonts_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9g1k01y3mhg3269rgp9yz04kd7p53ibb-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zn6siswrhwrrkdb374fqa22cvj0pjdi7-fontconfig-conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8dwi19v6fnlzznf3nvc6a7y1a18rhqpv-fc-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5sl74bb63iymyrc99361ca229p1kzyld-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sbx64296z5lzymbwm68386bm5n7wi72y-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gn5i3jklkvvm8zk9n3fzl9k878lj9zvp-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8hdg2ij59p6sik2za1m8iwrb5b3jaa9x-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4lxbcpryhy8ag8x9ldllqw3cq9n1gx4g-system_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kmzwl0p54ikijvs3k399mmqq7kzpyz1z-unit-script-mandb-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/awmy27j0a8pfw0ci2nagb8rhnyivddl5-fontconfig-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f7pndl5m26fgbyjcsk1hnqbskpjj887f-nixos-system-im-a-teapot-26.11.20261112.dirty.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/abenbow/projects/nixos-config#nixosConfigurations."pangolin".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

From all accounts, it looks like vivaldi has a dependency on a website in archive.org's web archive that serves the Symbola font

```
 https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/Symbola.zip
```

This website rate limits VPN trafic, which makes that zip file is unobtainable, so the build fails.

Is there any possible way to obtain these fonts from a more reliable source?

### Steps to reproduce

My flake is pinned at 

https://github.com/NixOS/nixpkgs/archive/fd514a84c469470eb9b682e240c7c250db271ede.zip, but any commit in this month appears to have the same issue whenever I rebuild.

### Minimal reproducer

```nix

```

### Expected behaviour

I'd like to be able to circumvent the need for an external (archived) website to obtain a font.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/abenbow/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/abenbow/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/abenbow/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/abenbow/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/abenbow/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ly75bn9mz0sbg20wxknj094b7709fq5p-lix-2.95.4/share`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/abenbow/.nix-defexpr/channels/nixpkgs`

### Notify maintainers


@marcusramberg 
@max06 
@wineee 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/593420
