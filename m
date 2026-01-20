From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd-verify-units-hook: init
Date: Tue, 20 Jan 2026 06:12:36 +0000
Message-ID: <481855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces a new hook for statically checking systemd units. By including it in `nativeInstallCheckInputs` and enabling `installCheckPhase`, it will run all units found in the default locations, as well as any locations specified.

There was a bit of an issue with running `systemd-analyze verify` inside the nix sandbox, because `/run/systemd` is not there and it doesn't seem like it's possible do make it. I eventually landed on working around it with bubblewrap, but if anyone has a better solution I'm all ears.

Another issue I met along the way was with man. I was originally planning to set `$PATH` and `$MANPATH` so that `systemd-analyze verify` would have everything it needed to check the manpages in `[Unit].Documentation=` directives, but it seemingly didn't want to pick up one or both of the envvars (probably `$MANPATH`, but I haven't verified). Left a TODO for this.

It would be cool if this could be run on all units in an entire nixos configuration, or a subset of them, but I'll leave that as a future idea for now.

Part of the code is copied from `udevCheckHook`.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481855
base-commit: a579f6fdeba98a96235b0f9d711f35738e1cd416
