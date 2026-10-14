From: "yoshihiro503" <yoshihiro503@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix: :bug: Rocqnavi: switch build to dune
Date: Wed, 14 Oct 2026 03:07:33 +0000
Message-ID: <573861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573861
X-GitHub-Login: yoshihiro503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rocqnavi (affeldt-aist/rocqnavi) switched its build system from Makefile to dune starting with release `0.6.0`. nixpkgs still had `buildPhase = "make";`, which no longer works with the dune-based source.

This broke the `rocqnavi` job of math-comp/math-comp's "Nix CI for bundle rocq-master" workflow, which tracks `rocqnavi.override.version = "master";`

(https://github.com/math-comp/math-comp/actions/runs/33101395977/job/98620051925)

## Things done

- `useDune = true;` instead of the Makefile-based `buildPhase`.
- Custom `installPhase` running plain `dune install`: the `installPhase`
  that `mkRocqDerivation` auto-generates for `useDune = true` assumes a Coq
  plugin installing theories under `$OCAMLFIND_DESTDIR/coq` and does
  `mv $OCAMLFIND_DESTDIR/coq $out/lib/coq/<ver>`. rocqnavi has no Coq
  theories, so that `mv` fails. The override here matches rocqnavi's own
  `rocq-navi.opam` build recipe instead.
- `opam-name = "rocq-navi";` so `dune build/install -p` targets the right
  package.
- Bump `defaultVersion`/`release` from `0.5.0` to `0.6.0` (first dune-based
  release); hash fetched via `nix-prefetch-url`.
- `throw` a clear error for any numeric version `< 0.6.0`, instead of
  silently falling through to the generic git-ref fetcher and failing with
  a confusing `HTTP error 404`. `version = "master"` is unaffected.

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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

cc @cohencyril

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573861
base-commit: 4c9af74aaf2fbbc0829c9081788c4c3340c7bca0
