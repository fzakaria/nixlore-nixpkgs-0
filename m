From: "yazeed" <yazeed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] proc-cli: init at 2.4.0
Date: Sat, 31 Oct 2026 03:11:05 +0000
Message-ID: <581248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581248
X-GitHub-Login: yazeed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

proc is a command-line tool for process and port management: it finds, inspects, stops and frees processes by port, PID, name or directory, with JSON output and fixed exit codes for scripts and coding agents. Homepage: https://proc-cli.com, source: https://github.com/yazeed/proc-cli. I'm its author and add myself as its maintainer.

The package installs the man page and the bash, zsh and fish completions that `proc` prints, runs the whole test suite with nothing skipped (`procps` on Linux, `darwin.ps` and `lsof` on macOS as check inputs, since the tests call `ps` and proc reads ports with `lsof` on macOS), checks the version with `versionCheckHook`, and has `nix-update-script` as its update script. On macOS it sets `__darwinAllowLocalNetworking`, since the tests listen on 127.0.0.1. From 2.2.0 proc also runs on FreeBSD and NetBSD, so `meta.platforms` lists them.

AI disclosure: the package expression and this description were written with Claude Code (Claude Opus 5.5) and reviewed by me before submitting; both commits carry an `Assisted-by:` trailer. It was checked by building it with its tests in the `nixos/nix` image (aarch64-linux) against the nixpkgs pinned in proc's `flake.lock`, and with `nixfmt --check`; the project's CI and its release also build this exact package with its tests on x86_64-linux and on aarch64-darwin with `sandbox = relaxed`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581248
base-commit: f049638e6b90672a12ceb3e8590c874640dbbfcf
