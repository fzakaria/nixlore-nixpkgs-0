From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] paraview: add withQt and mpiSupport options; add paraview-headless
Date: Sun, 25 Oct 2026 16:30:49 +0000
Message-ID: <578880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578880
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #578856 (the first two commits here, `vtk:`/`paraview: add headless EGL render test`, belong to that PR; review only the last two).

Adds `withQt ? true` and `mpiSupport ? true` to `paraview`. Both pass through to the external VTK (`vtk-full.override { withQt6 = withQt; inherit mpiSupport; }`) and to `PARAVIEW_USE_QT`/`PARAVIEW_USE_MPI`, and Qt-only bits (wrapQtAppsHook, the Qt propagated inputs, the icon and the Darwin app symlink) are skipped without Qt.

Without MPI, `VTK::FiltersParallelVerdict` is enabled explicitly on that VTK: ParaView requires it, but VTK only enables it as part of its MPI group, although the module does not use MPI. This is done inside `paraview` (not in `vtk/generic.nix`) so that `vtk` and `python3Packages.vtk` do not rebuild. As a result the headless VTK is its own derivation.

`paraview` now sets `strictDeps` and `__structuredAttrs` and has the Python interpreter in `nativeBuildInputs`. CMake's `FindPython3` needs the interpreter on the build side; before, Python only reached the build through the propagated `vtk`, which fails under `strictDeps` ("Could NOT find Python3 (missing: Python3_EXECUTABLE)"). **This changes the `paraview` derivation, so `paraview` and its dependents rebuild once** (`vtk`, `vtk-full` and `python3Packages.vtk` are unchanged).

Adds `paraview-headless = paraview.override { withQt = false; mpiSupport = false; }` (by-name) with `pname = "paraview-headless"`, so it does not collide with `paraview` in `nix-env`. `meta.mainProgram` is `pvpython`. For other combinations, use `paraview.override { withQt = ...; mpiSupport = ...; }` directly.

Use case: server-side and batch rendering (`pvpython`/`pvbatch --force-offscreen-rendering` with EGL), for example rendering services and MCP tools running in sandboxes or containers. The Qt GUI, the Qt plugin/wrapper environment and MPI are not needed there, and they add a large closure and runtime environment requirements. `paraview-headless.tests.egl-render` (from #578856) checks this path with Mesa's software EGL.

@guibert @qbisi: does a headless variant like this work for you as maintainers, or would you prefer a different shape (for example separate GUI/server outputs)?

Disclosure: prepared with Claude Code (Claude Opus 5.5 and Claude Sonnet 5.5); see the `Assisted-by:` trailers.

Verification on head 7c7a5802 (nixpkgs-vet and nixfmt pass locally; `nix-instantiate` evaluates `paraview`, `paraview-headless` and their tests; upstream CI checks pass). No package has been built for this head yet:
- An earlier head failed to configure on Linux and aarch64-darwin with the missing `Python3_EXECUTABLE`, which the `strictDeps` change above addresses.
- nixpkgs-review-gha runs for this head (x86_64-linux and aarch64-linux: https://github.com/caniko/nixpkgs-review-gha/actions/runs/41183942437, aarch64-darwin: https://github.com/caniko/nixpkgs-review-gha/actions/runs/41183944386) did not reach a result: the aarch64-darwin job failed building the review tooling, and the Linux jobs were cancelled at the hosted runner's 60-minute job limit while building. The paraview-headless VTK is a separate derivation and was not substituted from a cache, so it has to be built from source on the 2-core runners.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578880
base-commit: 9c1b405a24b453c071934ec40470eb8ba5138886
