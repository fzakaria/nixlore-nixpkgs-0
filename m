From: "James-1701" <James-1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/uptime-kuma: Make into modular service
Date: Tue, 03 Mar 2026 19:00:02 +0000
Message-ID: <496296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496296
X-GitHub-Login: James-1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrote a modular service to better understand the requirements for GSoC. This was pretty smooth sailing and only trouble I had was not realizing `options.services.uptime-kuma.enable` doesn't belong in `service.nix`. I pretty much just followed the procedure from `redlib` , `php` and `ghostunnel`. This shouldn't affect any user facing options at all ("tested" with `nix build .#nixosConfigurations.${test-host}.config.system.build.toplevel` where `test-host` had `services.uptime-kuma` enabled and configured using the standard user facing options).

Documented steps:

1. Added myself to `maintainers/maintainer-list.nix`
1. Found preexisting test, service and package declarations:
    - Test: `nixos/tests/uptime-kuma.nix`
    - Service: `nixos/modules/services/monitoring/uptime-kuma.nix`
    - Package: `pkgs/by-name/up/uptime-kuma/package.nix`
1. Added `passthru.services` to `pkgs/by-name/up/uptime-kuma/package.nix`
    - Replace `rec` with `(finalAttrs: ... )` if needed (didn't need it for this one, for modules that use rec you'll need to do this)
1. Cut the `systemd.services.uptime-kuma` attrset and replaced it with `system.services.uptime-kuma.imports = [ pkgs.uptime-kuma.services.default ];`
1. Created the modular service file as `service.nix` in the same dir as the package:
    - `pkgs/by-name/up/uptime-kuma/service.nix`
1. Moved the old systemd service and NixOS options to the new `service.nix`
1. Made needed adjustments to `service.nix`
1. Wrote test for modular service at `nixos/tests/uptime-kuma-modular.nix`
1. Added test to `nixos/tests/all-tests.nix`
1. Ran tests for both new and old services `nix build .#nixosTests.uptime-kuma` & `nix build .#nixosTests.uptime-kuma-modular`

All requirements for modular services meet:

- [X] Has a NixOS VM test
- [X] Has a `meta.maintainers` attribute
- [X] Systemd-specific definitions are behind `optionalAttrs (options ? systemd)` to promote portability.
- [X] `_class = "service"`
- [X] Modular services provided through `passthru.services` must override the default of the package option using `finalAttrs.finalPackage`
- [X] Is the modular services infrastructure sufficient for this service?

Also, I have some things within `service.nix` that I'm not entirely sure on how correct they are. If someone with more experience could look over this and provide feedback here, that would be very much appreciated!

On another note, I do understand that modular services may be a little controversial in the community right now. If the uptime-kuma maintainers don't wish to have the added maintenance and updated mental model, I completely understand. That being said, if merged, I will maintain the modular service for the foreseeable future.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [X] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/496296
base-commit: b21f4ef3da432790036cb5fe718d6a5d971e2756
