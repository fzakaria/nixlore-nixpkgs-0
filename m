From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sun, 05 Oct 2025 08:02:27 +0000
Message-ID: <448763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR goes over a few modules where `script` was easily replacable with `ExecStart` (or `preStart` with `ExecStartPre`). This gets rid of unnecessary bash wrappers, and lets you see the command being run directly from `systemctl cat <name>.service`.

I have avoided any services that use the wrapper to export envvars, uses redirection, or uses subshells.

For some services, I have added `WorkingDirectory` + `{Runtime,State}Directory` to replace a `cd`.

Another change this brings is that all commands, including those from coreutils, need to be addressed via an absolute path.

---

Nixos test coverage overview
- [X] authelia
- [ ] autofs
- [ ] bluemap
- [ ] boinc
- [X] certmgr
- [X] cloudlog
- [X] cyrus-imap
- [ ] dictd (#452862)
- [ ] dkimproxy-out
- [ ] dnscache
- [X] docker-registry
- [ ] errbot
- [ ] freeradius
- [X] galene
- [X] geth
- [X] glitchtip
- [X] gollum
- [X] h2o
- [X] healthchecks
- [ ] heartbeat
- [ ] hologram-agent
- [ ] ircd-hybrid
- [ ] jboss
- [ ] journalbeat
- [ ] journaldriver
- [ ] mediagoblin
- [ ] minetest-server
- [ ] miniflux ([broken on master](https://hydra.nixos.org/build/310058942), see #444413)
- [X] misskey
- [X] ncps
- [X] nexus
- [X] nghttpx
- [ ] nm-file-secret-agent
- [ ] nullmailer (#452850)
- [ ] oink
- [ ] opengfw
- [ ] ostinato
- [X] pangolin
- [X] paperless
- [ ] part-db
- [ ] pdnsd
- [ ] peering-manager (depends on broken package)
- [ ] pommed
- [ ] postgrey
- [X] prometheus-exporters/pgbouncer ([in `nixos/tests/prometheus-exporters.nix`](https://github.com/NixOS/nixpkgs/blob/faa5de48201f6158e8a7898b181beac4c82e1439/nixos/tests/prometheus-exporters.nix#L1149-L1190))
- [ ] promtail
- [ ] redsocks
- [X] silverbullet
- [ ] slurm
- [X] smokeping
- [ ] soteria
- [X] stalwart-mail
- [ ] supybot
- [ ] svnserve (#452950)
- [ ] syslog-ng
- [X] tailscale (indirectly available via `nixosTests.headscale`)
- [X] tandoor-recipes
- [X] thelounge
- [X] tinydns
- [ ] toxvpn
- [X] twingate
- [X] wakapi
- [ ] xinetd
- [ ] xray
- [ ] zerobin
- [X] zigbee2mqtt

Built tests with:

`NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix build .#nixosTests.authelia .#nixosTests.certmgr.systemd .#nixosTests.cloudlog .#nixosTests.cyrus-imap .#nixosTests.docker-registry .#nixosTests.galene.basic .#nixosTests.galene.file-transfer .#nixosTests.geth .#nixosTests.glitchtip .#nixosTests.gollum .#nixosTests.h2o.basic .#nixosTests.h2o.mruby .#nixosTests.h2o.tls-recommendations .#nixosTests.headscale .#nixosTests.healthchecks .#nixosTests.misskey .#nixosTests.ncps .#nixosTests.nexus .#nixosTests.nghttpx .#nixosTests.pangolin .#nixosTests.paperless .#nixosTests.prometheus-exporters.pgbouncer .#nixosTests.silverbullet .#nixosTests.smokeping .#nixosTests.stalwart-mail .#nixosTests.tandoor-recipes .#nixosTests.tandoor-recipes-script-name .#nixosTests.thelounge .#nixosTests.tinydns .#nixosTests.twingate .#nixosTests.wakapi .#nixosTests.zigbee2mqtt --impure`

## Things done

- Built on platform:
  - [ ] x86_64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/448763
base-commit: 6afbd37faac53e9f935aecea2535a77122d1187f
