From: "jtrv" <jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xdg-desktop-portal-termfilechooser: set sysconfdir to /etc
Date: Sat, 21 Nov 2026 20:02:57 +0000
Message-ID: <591443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591443
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, a system-wide config for xdg-desktop-portal-termfilechooser (for example `/etc/xdg/xdg-desktop-portal-termfilechooser/config` set through `environment.etc`) is silently ignored. The portal logs that no config was found and falls back to its defaults. This sets `sysconfdir` to `/etc` so the system path resolves to `/etc/xdg`.

Upstream builds the system config path from the install prefix (`meson.build`):

```meson
add_project_arguments('-DSYSCONFDIR="@0@"'.format(join_paths(prefix, sysconfdir)), language: 'c')
```

and only searches the user config dir plus that path (`src/core/config.c`):

```c
const char *prefixes[] = {config_home, SYSCONFDIR "/xdg"};
```

It never reads `$XDG_CONFIG_DIRS`, so under Nix the only system path it tries is `$out/etc/xdg`, which the package never populates. This is the same in 1.4.3, 1.5.0 and current main. Nothing is installed into sysconfdir, so the output is unchanged apart from the compiled-in path. `xdg-desktop-portal` itself already builds with `--sysconfdir=/etc`, as do many other packages.

Before (no config in `$HOME`, `-l TRACE`):
```
config: no config file found, using the default
```
After:
```
config: trying config file /etc/xdg/xdg-desktop-portal-termfilechooser/niri
config: trying config file /etc/xdg/xdg-desktop-portal-termfilechooser/config
config: parsing section filechooser, key cmd, value ...
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Testing: built on x86_64-linux and ran the built portal with `-l TRACE` and an empty `HOME`; it now looks in `/etc/xdg` and parses the config there (log above). On a switched NixOS system a save dialog now opens the configured picker (yazi in alacritty). Not done: `nixpkgs-review`, aarch64.

AI disclosure: I used Claude Code (Claude Opus 5.5) to track down the cause. I reviewed the change and tested it myself.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591443
base-commit: b6a40d71a4873bd5d52ed8a4be2e6113db2bad2a
