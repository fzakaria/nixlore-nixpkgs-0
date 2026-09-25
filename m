From: "Jotham-LEC" <Jotham-LEC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] greyline: init at 0.8.7
Date: Fri, 25 Sep 2026 06:50:23 +0000
Message-ID: <566729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566729
X-GitHub-Login: Jotham-LEC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 -- A live world-time desktop wallpaper with clocks for your cities, with day/night terminator.

[greyline](https://github.com/Jotham-LEC/greyline) is a live world-time desktop wallpaper, a recreation of the IBM/ThinkPad "World Time" Active Desktop. It's essentially a systemd user timer (or `greyline watch`) renders a PNG once a minute and hands it to the wallpaper tool the desktop already uses.

I'm the upstream author for this project.

Packaging notes:
- Source is the GitHub tag rather than the PyPI sdist, so the full test suite runs (321 passed, 1 skipped), including the check that the browser demo's JS port matches the Python maths (hence `nodejs` in `nativeCheckInputs`).
- Only `fontconfig` is wrapped onto `PATH` (for `fc-match`). The wallpaper tools (swaybg, swww, hyprpaper, feh, xwallpaper) are deliberately left to the user's session: greyline probes `PATH` and uses whichever one the desktop runs.
- Upstream also ships a flake with a home-manager module; this PR is just the package.

AI disclosure: the package expression, were drafted with Claude Code (Claude Opus 5.5), and both commits carry an `Assisted-by:` trailer. I reviewed the expression myself, and verified it with `nix-build -A greyline`, `nixpkgs-review` and `nix-build lib/tests/maintainers.nix`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566729
base-commit: eb704141fc3b0413db484261cbb4c56147826541
