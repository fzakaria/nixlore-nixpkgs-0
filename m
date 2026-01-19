From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/php-fpm: socket activate all units
Date: Mon, 19 Jan 2026 04:25:30 +0000
Message-ID: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR creates systemd socket units for all phpfpm instances, and relaxes the waiting constraints of various nixos tests to rely on only the reverse proxy. This change can let systemd buffer incoming traffic while restarting php-fpm units, as well as opening the door for sandboxing php-applications that don't do network requests themself into separate networking namespaces (e.g. with `PrivateNetwork=true`).

I also removed the dependency on `phpfpm.target` for `multi-user.target`, so the units can be started as needed.

Status of affected NixOS tests
- [X] `.#nixosTests.anuko-time-tracker`
- [X] `.#nixosTests.bookstack`
- [X] `.#nixosTests.castopod`
- [X] `.#nixosTests.cloudlog`
- [X] `.#nixosTests.davis`
- [X] `.#nixosTests.dokuwiki`
- [ ] `.#nixosTests.dolibarr` (broken on master)
- [X] `.#nixosTests.drupal`
- [X] `.#nixosTests.engelsystem`
- [X] `.#nixosTests.firefly-iii`
- [X] `.#nixosTests.firefly-iii-data-importer`
- [X] `.#nixosTests.grav`
- [X] `.#nixosTests.jirafeau`
- [X] `.#nixosTests.kanboard`
- [ ] `.#nixosTests.kimai` (broken on master)
- [X] `.#nixosTests.limesurvey`
- [X] `.#nixosTests.matomo`
- [X] `.#nixosTests.mediawiki.mysql`
- [X] `.#nixosTests.mediawiki.nginx`
- [X] `.#nixosTests.mediawiki.nohttpd`
- [ ] `.#nixosTests.mediawiki.postgresql` (broken on master)
- [X] `.#nixosTests.moodle`
- [X] `.#nixosTests.movim.ejabberd-h2o`
- [X] `.#nixosTests.movim.prosody-nginx`
- [X] `.#nixosTests.pixelfed.standard`
- [X] `.#nixosTests.privatebin`
- [X] `.#nixosTests.prometheus-exporters.php-fpm`
- [X] `.#nixosTests.roundcube`
- [X] `.#nixosTests.rss-bridge.caddy`
- [X] `.#nixosTests.rss-bridge.nginx`
- [X] `.#nixosTests.wordpress`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/481526
base-commit: 06cc62cfe71bee347a2a6e9e643a643e2375b75b
