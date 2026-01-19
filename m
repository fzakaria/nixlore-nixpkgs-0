From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] (Part 5) various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Mon, 19 Jan 2026 14:25:45 +0000
Message-ID: <481641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481641
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR goes over a few nixos modules where `script`/`preStart` was easily replacable with `ExecStart`/`ExecStartPre`.
This gets rid of unnecessary bash wrappers, and lets you see the command being run directly when running `systemctl cat <name>.service`.

It also makes some of the services usable with the bashless profile.

Since this is more or less a manual treewide, this is a single PR in a set of PRs that has been split into reviewable chunks.

Part 1: #481637
Part 2: #481638
Part 3: #481639
Part 4: #481640

NixOS test coverage
Modules with the checkbox checked have tests.

- [X] airsonic
- [X] davis
- [ ] dnscache
- [X] grafana
- [X] guix
- [X] kthxbye
- [X] meilisearch
- [ ] mqtt2influxdb
- [X] murmur (via mumble, botamusique)
- [X] openafs
- [X] openvpn (via initrd-network-openvpn/)
- [X] pihole-ftl
- [X] prometheus.alertmanager
- [X] sogo
- [X] traefik
- [X] webhook
- [ ] wg-access-server (broken on master)
- [X] wiki-js
- [ ] zitadel

`nix build .#nixosTests.airsonic .#nixosTests.davis .#nixosTests.grafana.basic .#nixosTests.grafana.provision .#nixosTests.guix.basic .#nixosTests.guix.publish .#nixosTests.kthxbye .#nixosTests.meilisearch .#nixosTests.mumble .#nixosTests.botamusique .#nixosTests.openafs .#nixosTests.initrd-network-openvpn .#nixosTests.pihole-ftl.basic .#nixosTests.pihole-ftl.dnsmasq .#nixosTests.prometheus.alertmanager .#nixosTests.sogo .#nixosTests.traefik .#nixosTests.webhook .#nixosTests.wiki-js -L`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/481641
base-commit: 585a313b44cd8193fe8a49b2a19f5948df4f9222
