From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] various: add null guards for nullable `EnvironmentFile` options
Date: Sat, 18 Oct 2025 21:00:22 +0000
Message-ID: <453326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453326
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds null-guards to usage of nullable environment-file options.

I have avoided modules that used an assertion with a descriptive message, and modules where the type of the option was non-nullable.

  NixOS test coverage
- [ ] appservice-discord
- [X] glance
- [X] kimai
- [X] lavalink
- [X] linkwarden
- [X] mattermost
- [X] mautrix-discord
- [ ] mautrix-meta (depends on `envoy` which fails due to FOD hash mismatch)
- [ ] mautrix-signal
- [ ] mautrix-telegram
- [ ] mautrix-whatsapp
- [X] mollysocket
- [X] pangolin
- [X] peertube
- [ ] pomerium (depends on `envoy` which fails due to FOD hash mismatch)
- [X] pufferpanel
- [X] yarr

Built with:

`NIXPKGS_ALLOW_INSECURE=1 nix build .#nixosTests.mautrix-discord .#nixosTests.peertube .#nixosTests.linkwarden .#nixosTests.glance .#nixosTests.lavalink .#nixosTests.mattermost .#nixosTests.mollysocket .#nixosTests.pufferpanel .#nixosTests.yarr .#nixosTests.pangolin .#nixosTests.kimai -L --impure`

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/453326
base-commit: 99ab324858f625e3103d959377e360bffba7c6a2
