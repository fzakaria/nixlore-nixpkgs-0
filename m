From: "kylescudder" <kylescudder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] spotify-tui: init at 0.1.0-unstable-2026-11-02
Date: Mon, 02 Nov 2026 16:58:16 +0000
Message-ID: <582314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582314
X-GitHub-Login: kylescudder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [spotify-tui](https://github.com/kylescudder/spotify-tui), a local-first terminal Spotify client built on Ratatui. It drives `spotifyd` over MPRIS (so no phone is needed to start playback), shows album artwork, and supports search plus artist and album browsing via the Spotify Web API (PKCE sign-in).

The wrapper puts `spotifyd` and `systemd` on `PATH` and defaults `SPOTIFY_TUI_SPOTIFYD` to nixpkgs' `spotifyd`, so the package works without extra setup. Bundled colour themes are installed to `share/spotify-tui/themes`.

Notes for reviewers:

- I am the upstream author and added myself as maintainer (separate first commit).
- Upstream has not cut a release yet, so this pins a commit with an `-unstable-` version. I'll switch to `tag = "v${finalAttrs.version}"` once a release is published.
- Linux only, matching what the project currently supports in the Nix flake.
- The unit tests (including the private D-Bus MPRIS restart test) run in `checkPhase` and pass.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy]. (Prepared with AI assistance, disclosed below; I reviewed and built it myself.)
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux (Docker `nixos/nix` with `sandbox = false`, so not sandboxed)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`spotify-tui --version`; the TUI itself needs a live Spotify account and `spotifyd`.)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582314
base-commit: 8cb8f896983571463db567ccfe6c98925afef48d
