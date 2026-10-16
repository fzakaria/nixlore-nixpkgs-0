From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waydroid: install the systemd unit
Date: Fri, 16 Oct 2026 10:24:05 +0000
Message-ID: <574789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574789
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The waydroid package ships a D-Bus activation file, `id.waydro.Container.service`, that names
`SystemdService=waydroid-container.service`, but it was built with `USE_SYSTEMD=0`, so the unit
itself wasn't installed. Outside NixOS, activating `id.waydro.Container` therefore fails, because
there is no unit to start. Falling back to the D-Bus file's `Exec=` doesn't help either: it passes
`-w`, which waydroid removed in 1.6.0 (upstream PR: https://github.com/waydroid/waydroid/pull/2450).

This installs upstream's `waydroid-container.service` and points its `ExecStart` at `$out/bin/waydroid`.

NixOS is unaffected: `virtualisation.waydroid` defines `systemd.services.waydroid-container`
itself and doesn't add the package to `systemd.packages`, so the shipped unit isn't used there.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

cc @bot-wxt1221

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574789
base-commit: 1ee4ed5c928131c7d150e6fcec33203f25d18bc8
