From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] various: replace `mkdir` in systemd units with `*Directory` equivalents
Date: Thu, 09 Oct 2025 10:01:45 +0000
Message-ID: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR goes over a few modules, and moves some of the `mkdir`, `chown`, `umask` and `cd` commands into equivalent systemd directives. For some units, this frees up the `ExecStartPre` script fully, for others it just moves the logic out of the way. It integrates better with systemd (required mounts automatically handled, `systemctl clean`, etc.), as well as just making the units more declarative.

I have mostly avoided services which either use the existence of the `/var/lib/<name>` directory as a conditional for migration of old logic, and those with movable data directories.

### Services with nixos tests

- [ ] zerotierone
- [X] lighttpd
- [ ] spice-vdagentd
- [ ] x2goserver
- [ ] uptime
- [X] nfs ([`nfs3.simple` fails for unrelated reasons](https://hydra.nixos.org/build/310059214))
- [X] sssd
- [ ] infinoted
- [X] consul
- [X] ente
- [ ] selfoss
- [X] matomo
- [X] dnsmasq (enabled in a bunch of other tests, indirectly tests through e.g. `dnscrypt-proxy`)
- [X] apcupsd
- [ ] teamviewer

`NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#nixosTests.lighttpd .#nixosTests.nfs4.simple .#nixosTests.nfs4.kerberos .\#nixosTests.sssd-legacy-config .#nixosTests.sssd-ldap .#nixosTests.consul .#nixosTests.ente .#nixosTests.matomo .#nixosTests.dnscrypt-proxy .#nixosTests.apcupsd`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/450232
base-commit: 7e6a43022abbb360c4d9d17d540edbd006421893
