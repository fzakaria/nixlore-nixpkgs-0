From: "tahuffman1s" <tahuffman1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] durdraw: init at 0.30.1
Date: Thu, 24 Sep 2026 00:32:07 +0000
Message-ID: <566366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366
X-GitHub-Login: tahuffman1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [durdraw](https://durdraw.org) ([source](https://github.com/durdraw/durdraw)), an ASCII, Unicode and ANSI art editor for Unix-like terminals, with animation support. Also ships `durfetch`, an animated system-info fetcher built on durdraw.

- `durfetch` is wrapped with `fastfetch` on `PATH` (it is optimized for fastfetch), and `ansilove` for PNG/GIF export.
- Includes a patch fixing a bug in durfetch by changing the fastfetch keys to neofetch ones so they can be read by durfetch. This is submitted [upstream](https://github.com/durdraw/durdraw/pull/146)
- Includes `TZDIR` in `preCheck` because `test_log_timestamp_timezone_local` needs zoneinfo, which is not available in the sandbox.

AI Disclosure: I used Claude Code (Claude Opus 5.5) to debug durfetch, and to update and convert my durdraw flake [here](https://github.com/tahuffman1s/durdraw-flake) to nixpkgs conventions. I also created the durfetch patch in this package using the same tool. I have amended my init commit to have a trailer indicating this.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566366
base-commit: 2357e3152e4f408ce31d08f53792a75c2894d4a9
