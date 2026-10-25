From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] paraview, vtk: add headless EGL rendering tests
Date: Sun, 25 Oct 2026 15:44:23 +0000
Message-ID: <578856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578856
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `passthru.tests.egl-render` for `paraview` and for Python-enabled `vtk` (`python3Packages.vtk`, `vtk-full`). Each test renders a sphere offscreen inside the build sandbox using Mesa's software EGL (`mesa.llvmpipeHook` plus `EGL_PLATFORM=surfaceless`): no GPU, no X server. VTK's automatic window selection is used (no `DISPLAY`, no `VTK_DEFAULT_OPENGL_WINDOW`), and the test asserts that the render window class is `vtkEGLRenderWindow`, so a silent fallback to X11/OSMesa fails, and that the rendered image is not uniform.

Why: ParaView 6 / VTK 9.4+ pick the OpenGL window at runtime (X, then EGL, then OSMesa), and a misconfigured headless setup tends to degrade silently. These tests pin the headless EGL path that server-side and batch users rely on.

The tests are Linux-only (VTK on Darwin uses Cocoa). Only `passthru` changes, so no rebuilds: CI labels `10.rebuild-linux: 0`, `10.rebuild-darwin: 0`.

nixpkgs-review-gha on head d1aab5af (`review-repository.yml`, `nixpkgs` backend, `skip_discovery`, explicit packages), https://github.com/caniko/nixpkgs-review-gha/actions/runs/41187257087: `paraview.tests.egl-render`, `python3Packages.vtk.tests.egl-render` and `vtk-full.tests.egl-render` all passed on x86_64-linux and aarch64-linux (`review-result.json` target outcomes `passed`, build and closure export `passed`, none failed). The targets were passed explicitly because the PR has no rebuilds, so changed-package discovery selects nothing.

Disclosure: prepared with Claude Code (Claude Opus 5.5); see the `Assisted-by:` trailers.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578856
base-commit: f0919378d25f0399f1c19bde5da96471777d66a7
