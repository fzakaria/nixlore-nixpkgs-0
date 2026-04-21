From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mosquitto: 2.0.22 -> 2.1.2, nixos/mosquitto: adapt to 2.1 deprecations
Date: Tue, 21 Apr 2026 12:28:01 +0000
Message-ID: <512073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512073
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #511207 (package commit cherry-picked with authorship preserved, thanks @2tefan).

Mosquitto 2.1 deprecated `password_file`, `acl_file`, `per_listener_settings` and the `auth_plugin*`/`auth_opt_*` aliases, with removal scheduled for 3.0.
This PR updates the NixOS module on top of the version bump:

- Allow the new 2.1 listener/bridge/global config keys in the freeform `settings` allowlists
- Emit `plugin`/`plugin_opt_*` instead of the deprecated `auth_plugin`/`auth_opt_*` aliases (both spellings accepted since 2.0)
- Generate per-listener auth via the bundled `mosquitto_acl_file.so`/`mosquitto_password_file.so` plugins instead of `acl_file`/`password_file`; upstream states these are the same code moved into plugins
- Add a version assertion since the plugins only ship with ≥ 2.1
- Release-notes entry for the new minimum package version

`per_listener_settings true` is kept for now since the module is built around per-listener auth and the 3.0 replacement semantics aren't finalised yet.

Closes #511207.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] (`nixosTests.mosquitto` passes)
  - [x] Manual built
- [ ] Ran `nixpkgs-review` on this PR
- NixOS Release Notes
  - [x] Module update: when the change is significant
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512073
base-commit: 9c75c0996a1876e022daad9df68d9b5190474e0d
