From: "arcbaseproject" <arcbaseproject@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] twmx: init at 2.1
Date: Mon, 02 Nov 2026 01:52:42 +0000
Message-ID: <582043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582043
X-GitHub-Login: arcbaseproject
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [twmx](https://github.com/arcbaseproject/twmx), a small tiling window manager for X11 in a single C file, grown out of TinyWM (`tinywm` is already in nixpkgs). Like dwm, it is configured at compile time through `config.h`. It has master/stack and monocle layouts with gaps, nine workspaces with one shown per monitor, XRandR multi-monitor support and the common EWMH/ICCCM hints, including struts for external bars.

- `twmx: init at 2.0`: modelled on the `dwm` package, including the `conf` and `patches` overrides, e.g. `pkgs.twmx.override { conf = ./config.h; }`.
- `nixos/twmx: init`: `services.xserver.windowManager.twmx`, modelled on the dwm module, with a release note.
- `maintainers: add arcbaseproject`: I am the upstream author.

**AI disclosure:** per the automation/AI policy, these commits and this description were drafted with Claude Code (Claude Opus 5.5), as stated in the `Assisted-by:` trailers. This PR stays a draft until I have reviewed all of it myself.

Local verification on x86_64-linux, nixpkgs master at 5c9de89ec:
- sandboxed `nix-build -A twmx`, plus a build with a custom `conf` (and a broken `conf` failing as expected)
- the built binary started under Xvfb and tiled windows
- evaluation of a NixOS system with `services.xserver.windowManager.twmx.enable = true`
- `nixfmt --check` on all touched files

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582043
base-commit: 726becdefa58c7fa73e8ed6d2bec27401dbad574
