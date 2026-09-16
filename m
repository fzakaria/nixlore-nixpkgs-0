From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] timekpr: 0.5.8 -> 0.5.10
Date: Wed, 16 Sep 2026 14:28:12 +0000
Message-ID: <563925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563925
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps timekpr from 0.5.8 to 0.5.10.

The main motivation is that 0.5.8 does not work on Python 3.14: `configparser` now
rejects keys containing the delimiter, and timekpr writes its commented config
template through it, so `timekprd` dies while initialising the per-user config.
Upstream rewrote configuration handling to stop using `configparser` altogether in
[`59608a8`](https://git.launchpad.net/timekpr-next/commit/?id=59608a8dae5470d9ca0dd81211da0f6c7ccd5ef9),
released in 0.5.9, which fixes it at the source.

0.5.10 also turned `bin/timekpr{a,c,d}` from Python scripts into `/bin/sh` launchers
that `exec /usr/bin/python3 ...`, so `patchShebangs` no longer reaches the interpreter.
Without patching that path the installed binaries fail at runtime with
`/usr/bin/python3: No such file or directory`, hence the extra `substituteInPlace`.

Verified after the bump that `timekprd` starts under Python 3.14 and gets all the way
to D-Bus name registration, failing only with `org.freedesktop.DBus.Error.AccessDenied`
because it is not running as root.

Upstream release notes: https://mjasnik.gitlab.io/timekpr-next/

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

### AI usage

This change was prepared with the assistance of Claude Code (Opus 5): it located the
upstream fix, updated the package, and ran the builds and runtime checks described
above. The result was reviewed by me before submitting. The commit carries an
`Assisted-by:` trailer.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563925
base-commit: 891305c4697f696927ca52e9775de08a9946dc6b
