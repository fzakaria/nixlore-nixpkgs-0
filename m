From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] register custom XKB layouts with IBus
Date: Wed, 09 Dec 2026 22:44:59 +0000
Message-ID: <600069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600069
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209224459.vumq6PwISP-VKXsa3A3BDZ568fq5Vj5ujv7Oa9hbLv0@z>

## Motivation

I use custom English and Russian keyboard layouts, configured through `services.xserver.xkb.extraLayouts`.
Although these layouts are available to the desktop environment, I encountered repeated errors from GNOME Shell in the boot journal:
```
Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.Failed: Cannot find engine xkb:qwerty_rnk::eng.
```
This happens because IBus generates its XKB engine registry (`share/ibus/component/simple.xml`) at package build time using the standard XKB rules.
Consequently, custom layouts defined in the NixOS configuration are missing from the IBus registry.
As a workaround, I maintained a local overlay that manually registered my custom layouts in simple.xml. This PR generalizes that workaround for all NixOS users with custom XKB layouts.

Changes
- Add an optional `xkbRules` argument to `ibus-with-plugins`.
- Regenerate `simple.xml` using the upstream IBus generator and the NixOS-generated XKB rules when custom layouts are configured.
- Preserve existing behavior for systems without custom layouts.
- Extend the IBus NixOS test to verify that both custom and standard XKB engines are registered.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600069
base-commit: 02afbaee0e34f94feda2ddde2a924a9283a33185
