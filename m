From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] miri: init at 0.1.3
Date: Tue, 20 Oct 2026 23:51:30 +0000
Message-ID: <576598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576598
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Miri, a Niri WM extension that supports non-standard tiling layouts.

https://github.com/MintyDoggo/miri

Miri is a single binary that runs a server process on Niri startup (`miri service`) and sends commands to it from your WM's keybindings (`miri action`). Doing a simple test from the command line is also very easy.

### Testing, for Non-Niri Users

Make sure it builds and run `miri help`:
```console
$ miri help
Usage: miri <COMMAND>

Commands:
  service
  action
  get
  override
  help      Print this message or the help of the given subcommand(s)

Options:
  -h, --help  Print help
```
This is about all you can test without Niri as your WM.

### Testing, for Niri Users

Make sure it builds and test a master stack layout from the command line. No Niri config changes needed. First, make a new Niri workspace with 3+ windows, then try this:
```console
$ miri service start
[EVENT]: windows changed
```
The service process above stays running in the foreground. From a second terminal in the same workspace, run:
```console
$ miri action set-focused-workspace-mode master
```
This should exit 0 and move your workspace windows into an arrangement like this:

https://github.com/user-attachments/assets/cf36facc-dde1-465f-aaa6-e81c530a5d00

If you see something like the above: Test passed!

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576598
base-commit: 8fe4700e7ed586e0725176c7d97f461ee81c19ef
