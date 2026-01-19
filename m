From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] (Part 3) various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Mon, 19 Jan 2026 14:24:31 +0000
Message-ID: <481639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481639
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
Part 2: #481638

NixOS test coverage
Modules with the checkbox checked have tests.

- [X] authelia
- [ ] bluemap
- [X] certmgr
- [X] cloudlog
- [X] galene
- [X] glitchtip
- [X] h2o
- [X] healthchecks
- [ ] hologram-agent
- [ ] jboss
- [ ] mediagoblin
- [X] miniflux
- [X] misskey
- [X] nexus
- [X] part-db
- [X] peering-manager
- [X] silverbullet
- [X] tinydns
- [ ] toxvpn
- [X] twingate
- [X] wakapi
- [ ] xinetd
- [ ] xray
- [ ] zerobin

`NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix build .#nixosTests.authelia .#nixosTests.certmgr.command .#nixosTests.certmgr.systemd .#nixosTests.cloudlog .#nixosTests.galene.basic .#nixosTests.galene.file-transfer .#nixosTests.glitchtip .#nixosTests.h2o.basic .#nixosTests.h2o.mruby .#nixosTests.h2o.tls-recommendations .#nixosTests.healthchecks .#nixosTests.miniflux .#nixosTests.misskey .#nixosTests.nexus .#nixosTests.nexus .#nixosTests.part-db .#nixosTests.peering-manager .#nixosTests.silverbullet .#nixosTests.tinydns .#nixosTests.twingate .#nixosTests.wakapi -L --impure`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/481639
base-commit: de357df1792ab8956b11085ea664d0935be9d9fc
