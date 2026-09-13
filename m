From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/39] dart / flutter: enable strictDeps, enable structuredAttrs, modernize packages
Date: Sun, 13 Sep 2026 16:10:21 +0000
Message-ID: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible more in-depth replacement for https://github.com/NixOS/nixpkgs/pull/553331 .

I'm admittedly not very familiar with the Dart/Flutter ecosystem, but from a `structuredAttrs` point of view, I don't like how that PR removes `passAsFile` (as would be necessary to allow for `structuredAttrs`), but then re-introduces the implementation detail of `...Path` into env.

This - rather large - PR takes a more holistic approach and tries to move the complete ecosystem forward into the `strictDeps` / `structuredAttrs` world. As a precedent, tcl, a package set of similar size, [has been updated in one big sweep as well](https://github.com/NixOS/nixpkgs/pull/551143).

Walking through the commits:

* [dart/flutter: enable strictDeps / structuredAttrs for helper derivations](https://github.com/NixOS/nixpkgs/pull/562933/changes/b909a626ca042512c82497ccb0ef9dc26fcd5f23) These should be instances of trivially enabling `strictDeps` and `structuredAttrs` on simple `runCommand` or `mkDerivation` derivations, where the *Inputs are fixed and limited.
* [dart: enable strictDeps, enable structuredAttrs](https://github.com/NixOS/nixpkgs/pull/562933/changes/1ded8188f876c60b0af196c726429eec39ff2433) This enables `strictDeps` and `structuredAttrs` for the dart compiler itself. This should also be relatively safe since it doesn't affect any packages transitively.
* [dart-source: enable strictDeps, enable structuredAttrs](https://github.com/NixOS/nixpkgs/pull/562933/changes/42904ba631523c5b18a027c67abcacd715aa733b) Same, but for `dart-source`.
* Then three more somewhat trivial PRs for helpers
* [build{Dart,Flutter}Application: enable strictDeps, use structuredAttrs instead …](https://github.com/NixOS/nixpkgs/pull/562933/changes/086908a67ec786eba61eb5d4bd423ad3deb95cbc) This is the part where `passAsFile` gets removed and `strictDeps` and `structuredAttrs` are enabled for the builder. This is a potentially breaking change for out-of-tree packages (and thus gets a release note) but the in-tree packages don't seem to mind (subject to some more in-depth checking).
* [build{Dart,Flutter}Application: make extraWrapProgramArgs a list and …](https://github.com/NixOS/nixpkgs/pull/562933/changes/ec43675a59e7374ca3576371e8629e476a2e2616) In the spirit of `structuredAttrs`, the `extraWrapProgramArgs` argument should be a list to match other wrapper arguments.
* [build{Dart,Flutter}Application: add backward compatibility for extraW…](https://github.com/NixOS/nixpkgs/pull/562933/changes/a4b08b8140108bf0bfd3f2fb5f4dc3ac3dcdecb1) Try to provide some grace period for out of tree packages; this could be dropped.
* Migrate all in-tree packages to use the list and clean up explicit `strictDeps`/`structuredAttrs` that are now set in the builder.
* Various small modernizations for packages that use `buildFlutterApplication`.

I've noticed that for my test package `butterfly`, the output of the build does change: apparently the wrapper processed the `GIO_EXTRA_MODULES` variable twice (possibly related to the `eval`?), so removing that seems like an improvement as well.

I.e., on `master`, the `butterfly` wrapper starts with:
```
#! /nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash -e
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES:+':'$GIO_EXTRA_MODULES':'}
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES/':''/nix/store/w70g5ji1q5wrgq8m3jc5rbw555wkanqi-dconf-0.49.0-lib/lib/gio/modules'':'/':'}
GIO_EXTRA_MODULES='/nix/store/w70g5ji1q5wrgq8m3jc5rbw555wkanqi-dconf-0.49.0-lib/lib/gio/modules'$GIO_EXTRA_MODULES
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES#':'}
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES%':'}
export GIO_EXTRA_MODULES
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES:+':'$GIO_EXTRA_MODULES':'}
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES/':''/nix/store/w70g5ji1q5wrgq8m3jc5rbw555wkanqi-dconf-0.49.0-lib/lib/gio/modules'':'/':'}
GIO_EXTRA_MODULES='/nix/store/w70g5ji1q5wrgq8m3jc5rbw555wkanqi-dconf-0.49.0-lib/lib/gio/modules'$GIO_EXTRA_MODULES
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES#':'}
GIO_EXTRA_MODULES=${GIO_EXTRA_MODULES%':'}
export GIO_EXTRA_MODULES
[...]
```
After this PR only one set remains.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562933
base-commit: 63fb804bb6bff33b29e2574a88ff0499a1c7147a
