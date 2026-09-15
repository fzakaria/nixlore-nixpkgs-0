From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/showmethekey: init module
Date: Tue, 15 Sep 2026 00:12:40 +0000
Message-ID: <563382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563382
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wayland compositors, global input listening requires reading raw `/dev/input/*` device nodes. Upstream `showmethekey` handles this by having the GUI frontend (`showmethekey-gtk`) spawn the backend CLI (`showmethekey-cli`) via `pkexec`.

On NixOS, this currently fails out of the box for two reasons:
1. `pkexec` lacks setuid root permissions unless `security.polkit.enablePkexecWrapper = true` is set, producing `pkexec must be setuid root`.
2. Users who prefer to avoid enabling a system-wide `pkexec` SUID binary have no supported way to run `showmethekey` without manually adding their user to the `input` group (which exposes a continuous keylogger attack surface across all user processes).

This PR introduces `programs.showmethekey` to configure proper integration out of the box.
I Added `nixos/modules/programs/showmethekey.nix` with options:
  - `programs.showmethekey.enable`: Exposes the package and its Polkit action files system-wide.
  - `programs.showmethekey.useSetuidWrapper`: (Default: `false`) Generates a dedicated setuid root wrapper for `showmethekey-cli` at `/run/wrappers/bin/showmethekey-cli` and patches `showmethekey-gtk` to invoke the wrapper directly, removing the dependency on `pkexec`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563382
base-commit: 72b62537a6b0d7605e6fdca35c3baf7a0a9c5d2f
