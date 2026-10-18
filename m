From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] t3code: provide Linux headless browser libraries
Date: Sun, 18 Oct 2026 17:29:15 +0000
Message-ID: <575675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575675
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

T3 Code downloads its pinned Chrome for Testing headless shell at runtime, so build-time ELF fixups cannot supply its libraries. On NixOS, the current package fails to start that browser with `libglib-2.0.so.0` missing. `t3 browser setup` reports `T3's browser is missing ...; setup installs them.` ([upstream source](https://github.com/pingdotgg/t3code/blob/v0.1.0/apps/server/src/cli/browser.ts#L137)), listing 22 libraries in the local reproduction.

Add the Linux headless browser libraries to the existing wrappers' `LD_LIBRARY_PATH`. Desktop preview tabs normally use Electron's webviews. However, [HTML preview screenshots](https://github.com/pingdotgg/t3code/blob/v0.1.0/apps/server/src/htmlRender/HtmlRender.ts#L451) and [recording](https://github.com/pingdotgg/t3code/blob/v0.1.0/apps/server/src/preview/ServerBrowser.ts#L1507) still use the downloaded headless browser, so both wrappers need the library path.

Add two `passthru.tests`:

- Web smoke test: `web` starts `t3 serve` with a temporary home and a dynamically allocated loopback port, checks the environment descriptor and HTML entry point, and stops the server in `finally`.
  - An alternative would be matching [upstream's ready log](https://github.com/pingdotgg/t3code/blob/81493efb71e8e8244f95d3e9f71d8369654ab151/apps/server/src/startupAccess.ts#L122).
- Native module loading: `pty` uses the desktop package's actual Electron with `ELECTRON_RUN_AS_NODE=1` to load the installed node-pty, spawn Bash, and check output and exit status within a timeout. Expose that Electron through passthru so the test follows runtime updates. The existing node-pty RPATH fix remains in place.

Validation on x86_64-linux:

- Package build and both smoke tests pass: `nix-build -A t3code -A t3code.tests.web -A t3code.tests.pty --no-out-link`.
- The downloaded browser successfully dumps a local HTML page's DOM with the wrapper's library path and its sandbox enabled.
- nixfmt, Ruff, and `git diff --check` pass.

Code, tests, commit text, this description, and verification were assisted by Codex using gpt-6.1-sol.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575675
base-commit: ec17a7780675d2a6897c41d41b9913d8d6f1b621
