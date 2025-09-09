From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/wpa_supplicant: allow duplicate network blocks
Date: Tue, 09 Sep 2025 08:42:19 +0000
Message-ID: <441410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441410
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow users to specify more than one network block of the same SSID.
In addition, allow the specification of its BSSID to better distinguish these network blocks.

An example usecase is that a lot of the local café shop of the same brand share the same SSID but not the same password. It would be necessary for me to set up these passwords in independent network blocks to make it work.

In `.../share/doc/wpa_supplicant/wpa_supplicant.conf.example` packaged in the `wpa_supplicant` package, I found this documentation somewhat confirming my idea that it is possible to have duplicate SSID name while BSSID differs.
```
# network block
#
# Each network (usually AP's sharing the same SSID) is configured as a separate
# block in this configuration file. The network blocks are in preference order
# (the first match is used).
#
# network block fields:
#
... elided
# ssid: SSID (mandatory); network name in one of the optional formats:
#       - an ASCII string with double quotation
#       - a hex string (two characters per octet of SSID)
#       - a printf-escaped ASCII string P"<escaped string>"
... elided
# bssid: BSSID (optional); if set, this network block is used only when
#       associating with the AP using the configured BSSID
#
```## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/441410
base-commit: 5fadb6f74d9708a2d0c83fc54b12df3e9c7be390
