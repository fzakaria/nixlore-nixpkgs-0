From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prismlauncher: give Prism stable java paths
Date: Sun, 25 Oct 2026 10:30:25 +0000
Message-ID: <578739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578739
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys, I ran into the issue from #562371: Prism saves the path of every Java it detects, and since those were store paths, my instances broke after a system update and a GC.

This makes the wrapper keep a symlink per JDK in `~/.local/share/PrismLauncher/nix-jdks` (`openjdk-17` etc.), repoint it on each launch, and pass those to Prism instead. If that directory isn't writable it falls back to the store paths like before.

A few things worth knowing:

- Already-saved Java paths still point into the store, so you have to re-detect Java once.
- Prism decides whether to re-check a Java by its path and mtime, and both stay the same when the link moves to a new minor release. The settings page can then show the old minor version. Hashing the resolved path in Prism would fix that, if you think that's worth doing upstream.
- Native libraries (the other half of the issue) aren't covered here.

I wrote this with Claude Code (Claude Opus 5.5), had it reviewed by Codex (GPT-6.1-sol), and reviewed and tested it myself.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578739
base-commit: a0e5e417566f03411e3fbe68d31783d63f10fb00
