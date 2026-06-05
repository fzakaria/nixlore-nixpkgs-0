From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] emacs31: init
Date: Fri, 05 Jun 2026 14:36:30 +0000
Message-ID: <528448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528448
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs 31.0.90 is out, yay!

See the announcement here:

https://lists.gnu.org/archive/html/emacs-devel/2026-06/msg00118.html

This is still WIP, but I wanted to put this out here ASAP to have something to show and gather feedback.

TODO:
- [x] Review each patch applied (which I copied from current emacs-30 build) and either drop (if applied upstream) ~~or refresh them (if necessary)~~ Thanks, @jian-lin!
- [x] ~~The tar.xz has not yet propagated to the mirrors~~, so fetching is not working right now. EDIT: @jian-lin identified the issue: prereleases are not propagated to the mirrors, but rather served through https://alpha.gnu.org/emacs/pretest/
- [x] ~~The hash of the source tar.xz as processed by the derivation does not match the one I obtain by downloading and adding it to the store manually:~~
EDIT: @jian-lin noticed that the hash was reproduced correctly by using nix-prefetch-file + nix hash \o/
EDIT2: PEBCAK.  Thanks to @jian-lin for clarifying the correct usage:
```
nix store prefetch-file --unpack https://alpha.gnu.org/gnu/emacs/pretest/emacs-31.0.90.tar.xz
```
- [x] update `with*` flags in `make-emacs.nix` if needed
- [ ] nixpkgs-vet complains:

<pre>
building '/nix/store/acf2xj7y4nfh3pk9zdrj4v83zbx5mr27-nixpkgs-vet.drv'...
- Attribute `pkgs.emacs31` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
 (NPV-164)
- Attribute `pkgs.emacs31` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (NPV-166)
- Attribute `pkgs.emacs31-gtk3` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
 (NPV-164)
- Attribute `pkgs.emacs31-gtk3` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (NPV-166)
- Attribute `pkgs.emacs31-nox` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
 (NPV-164)
- Attribute `pkgs.emacs31-nox` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (NPV-166)
- Attribute `pkgs.emacs31-pgtk` is a new package with `strictDeps` unset or set to `false`.
  Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
 (NPV-164)
- Attribute `pkgs.emacs31-pgtk` is a new package with `__structuredAttrs` unset or set to `false`.
  Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
 (NPV-166)
This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
error: Cannot build '/nix/store/acf2xj7y4nfh3pk9zdrj4v83zbx5mr27-nixpkgs-vet.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/243vy86rc65d5fqhvkf8b06b5xm20awl-nixpkgs-vet
       Last 25 log lines:
       > - Attribute `pkgs.emacs31` is a new package with `strictDeps` unset or set to `false`.
       >   Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-164)
       > - Attribute `pkgs.emacs31` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-166)
       > - Attribute `pkgs.emacs31-gtk3` is a new package with `strictDeps` unset or set to `false`.
       >   Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-164)
       > - Attribute `pkgs.emacs31-gtk3` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-166)
       > - Attribute `pkgs.emacs31-nox` is a new package with `strictDeps` unset or set to `false`.
       >   Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-164)
       > - Attribute `pkgs.emacs31-nox` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-166)
       > - Attribute `pkgs.emacs31-pgtk` is a new package with `strictDeps` unset or set to `false`.
       >   Please enable `strictDeps = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-164)
       > - Attribute `pkgs.emacs31-pgtk` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/top-level/all-packages.nix.
       >  (NPV-166)
       > This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
       For full logs, run:
         nix log /nix/store/acf2xj7y4nfh3pk9zdrj4v83zbx5mr27-nixpkgs-vet.drv
To run locally: ./ci/nixpkgs-vet.sh master https://github.com/NixOS/nixpkgs.git
If you're having trouble, ping @NixOS/nixpkgs-vet
Error: Process completed with exit code 1.
</pre>

Ref: #342408 (previous introduction of an Emacs pretest)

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/528448
base-commit: cccc7de3a2ff11fade9421779fd2b01f455924e4
