From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Split outputs across nixpkgs to shrink runtime closures
Date: Fri, 01 May 2026 01:42:10 +0000
Message-ID: <515268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515268
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Many packages currently produce a single `out` output containing binaries, libraries, headers, manpages, docs, and tests. When such a package is used as a `nativeBuildInput` (e.g. `gobject-introspection`, `appstream-glib`, `wayland-scanner`, `gettext`), every consumer that depends on it transitively pulls the build-only binaries and helpers into its runtime closure.
Manual section: [Multiple outputs](https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output).

Splitting outputs (`out`, `dev`, `bin`, `lib`, `man`, `doc`, `static`, `devdoc`) lets us:

- Keep build-time helpers in `dev`/`bin` so they don't enter runtime closures via `nativeBuildInputs`.
- Move headers, `pkg-config` files, and `.gir`/`.typelib` discovery into `dev`, separated from the runtime libs in `out`.
- Reduce closure sizes, especially for GNOME, KDE, ROCm, and CUDA package sets where helpers are large.

## Common patterns

- **Library + tools:** `outputs = [ "out" "dev" "bin" ]`, runtime libs in `out`, headers/pkg-config in `dev`, CLIs in `bin`.
- **Library with build-time helpers:** `outputs = [ "out" "dev" ]; outputBin = "dev";` — putting build-only helpers in `dev` so plain runtime users don't pull them.
- **Doc-heavy:** add `man` and/or `devdoc` to peel large docs off the hot path.
- **Static archives:** `static` output for packages that ship `.a` files alongside `.so`.

## Common gotchas

- Cyclic references between `out` and `dev` (e.g. a `.la` or `pkg-config` file in `dev` pointing at `$out/lib`, plus an RPATH in `$out/lib` referencing something in `dev`).
- `propagatedBuildInputs` propagation: see #28326 — the `dev` output gets selected automatically, which can over-propagate.
- Build systems that hardcode paths and break when `bin` / `lib` / `share` aren't sibling directories under one prefix (CMake, Autotools, etc. — usually fixable with `configureFlags` or post-fix hooks).
- Cross-compilation: split outputs interact with `pkgsBuildHost` / `pkgsBuildBuild` selection.

## Candidate criteria

Good targets typically satisfy at least one of:

1. Frequently appears in `nativeBuildInputs` across the tree.
2. Ships large helper binaries or docs that aren't needed at runtime.
3. Is a measurable contributor to closure size of common end-user apps (Firefox, GNOME apps, KDE apps, etc.).

A `nix path-info -rsSh` analysis on a popular package is the easiest way to find offenders for a given closure.

## Known issues / requests

(seed list — please add more in comments)

### Per-package split requests

- #32293
- #32817
- #45462
- #73288
- #87267
- #114824
- #121220
- #173462
- #226869
- #253900
- #276846
- #361724
- #469882

### Closure-size issues likely fixable via output splits

- #62421
- #104038

### Tooling / cross-cutting blockers

- #16182
- #28326
- #164141
- #224956
- #249647
- #323126

## How to contribute

1. Pick a package from the list above (or find your own offender via closure analysis).
2. Set `outputs` as appropriate.
3. Run the package's tests and at least one downstream consumer build to catch broken paths.
4. Where the change shrinks a notable closure, mention the before/after `nix path-info -rsSh` numbers in the PR.
5. Reference this issue from the PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515268
