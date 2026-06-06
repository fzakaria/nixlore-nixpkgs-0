From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: enable __structuredAttrs
Date: Sat, 06 Jun 2026 10:27:22 +0000
Message-ID: <528753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528753
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up of #528448.

The recent addition to emacs31 packages revealed, via `nixpkgs-vet`, that we are lacking some strictures in the emacs derivation:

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

As clarified by @jian-lin in his [comment](https://github.com/NixOS/nixpkgs/pull/528448#discussion_r3364594089), we need to enable `strictDeps` and `__structuredAttrs` on the Emacs derivation.

UPDATE: `strictDeps` has been dealt with on #529355.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/528753
base-commit: 2ef2f7e4a2999ffaab2ac987e69f5f8e29ec73cf
