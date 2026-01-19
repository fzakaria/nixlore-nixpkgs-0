From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] (Part 2) various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Mon, 19 Jan 2026 14:23:59 +0000
Message-ID: <481638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481638
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a partial revert of 39e9380

This PR goes over a few nixos modules where `script`/`preStart` was easily replacable with `ExecStart`/`ExecStartPre`.
This gets rid of unnecessary bash wrappers, and lets you see the command being run directly when running `systemctl cat <name>.service`.

It also makes some of the services usable with the bashless profile.

Since this is more or less a manual treewide, this is a single PR in a set of PRs that has been split into reviewable chunks.

Part 1: #481637

NixOS test coverage
Modules with the checkbox checked have tests.

- [ ] freeradius
- [ ] ircd-hybrid
- [X] nghttpx
- [ ] nm-file-secret-agent
- [ ] oidentd (#456126)
- [ ] ostinato
- [X] pangolin
- [X] paperless
- [ ] pdnsd
- [X] prometheus-exporters.pgbouncer
- [ ] redsocks
- [X] smokeping
- [ ] supybot
- [X] svnserve
- [X] tailscale (via `headscale`)
- [X] tandoor-recipes
- [X] thelounge

`nix build .#nixosTests.paperless .#nixosTests.svnserve .#nixosTests.tandoor-recipes .#nixosTests.tandoor-recipes-media .#nixosTests.tandoor-recipes-script-name .#nixosTests.prometheus-exporters.pgbouncer .#nixosTests.nghttpx .#nixosTests.pangolin .#nixosTests.smokeping .#nixosTests.headscale .#nixosTests.thelounge -L`

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/481638
base-commit: c87d1f28379514724c2cc27ebf5714a39271170e
