From: "UnderTheCarpet" <UnderTheCarpet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencloud-desktop v2: generate plugin metadata
Date: Mon, 27 Oct 2025 14:34:19 +0000
Message-ID: <456214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456214
X-GitHub-Login: UnderTheCarpet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following error for me when starting `opencloud-desktop`:
```
QList(qrc:/qt/qml/eu/OpenCloud/gui/qml/AccountBar.qml:18:1: Failed to extract plugin meta data from '/nix/store/1281zvpdy77rxsdcva0dwvlwdw8jpm5h-opencloud-desktop-2.0.0/lib/qt-6/qml/eu/OpenCloud/gui/libOpenCloudGuiplugin.so': '/nix/store/1281zvpdy77rxsdcva0dwvlwdw8jpm5h-opencloud-desktop-2.0.0/lib/qt-6/qml/eu/OpenCloud/gui/libOpenCloudGuiplugin.so' is not a Qt plugin (metadata not found)
    import eu.OpenCloud.gui 1.0
    ^)
```
It instructs CMake to generate Qt plugin metadata required for Qt 6, as far as I understand.

Apparently, this is a non-issue for 3.0.0(beta), so this is merely a workaround until 3.0.0 is released.

@FKouhai

## Things done

- Built on platform:
  - [x] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/456214
base-commit: 5afd88b9868f7220f9e4022f4cf363d858309d07
