From: "KanagawaMarcos" <KanagawaMarcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] rayforge: init at 1.11.2
Date: Mon, 21 Sep 2026 11:47:56 +0000
Message-ID: <565514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565514
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Rayforge](https://github.com/barebaric/rayforge) 1.11.2, a 2D CAD and G-code sender for GRBL, Marlin, Ruida and Smoothieware based laser cutters and engravers, built with GTK4 and libadwaita.

Four of its Python dependencies were missing from Nixpkgs, so they are added first, one commit each:

| Package | Version | Notes |
| --- | --- | --- |
| `python3Packages.asyncudp` | 0.11.0 | pure Python |
| `python3Packages.raygeo` | 1.53.0 | Rust extension (PyO3/maturin) |
| `python3Packages.ruida-pa` | 0.20.4 | pure Python |
| `python3Packages.vtracer` | 0.6.15 | Rust extension (maturin) |

All four exist to serve `rayforge`, which is packaged in the same PR, so each new library has a dependent here as `pkgs/README.md` asks for.

### Notes for reviewers

A few things in these expressions are not obvious, so here is the reasoning:

- **`rayforge`: the version is patched in.** Upstream uses `setuptools-git-versioning`, which derives the version from a git repository that the release tarball does not carry. `postPatch` pins it and drops the plugin from `build-system`. Verified: `result/bin/rayforge --version` prints `rayforge 1.11.2`.
- **`rayforge`: `pythonRemoveDeps = [ "opencv_python" ]` is spelled with an underscore.** `cv2` comes from `opencv4`, whose dist-info is named `opencv`, so the declared dependency cannot be satisfied. The spelling matters because `pythonRelaxDepsHook` greps `Requires-Dist` literally without normalising the name, and upstream's `requirements.txt` uses an underscore.
- **`rayforge`: tests run under `xvfb-run`.** Upstream's `addopts` already deselects the `ui` and `stress` marks, but some tests under `tests/ui_gtk` instantiate GTK widgets without carrying the `ui` mark and segfault headless. `GSK_RENDERER=cairo` avoids needing GL. `HOME` is set because `rayforge/config.py` creates its config and log directories at import time. Result: 6701 passed, 877 deselected.
- **`raygeo`: `FONTCONFIG_FILE` with DejaVu.** The text-to-geometry tests request the `DejaVu Sans` family explicitly and the layout tests assert on real glyph metrics; without fonts they return empty geometry. With `makeFontsConf` the full suite passes: 3919 passed, 0 failed.
- **`ruida-pa`: `pythonImportsCheck` is `ruidadriver`.** The distribution name and the installed module name differ. It also needs `pythonRelaxDeps = [ "bokeh" ]`, since upstream requires bokeh >= 3.9 while Nixpkgs is on 3.8.x; `rayforge` does not use the bokeh-backed visualisation.
- **No `adwaita-icon-theme`.** It is tempting to add it to `buildInputs`, but `wrapGAppsHook4` only propagates `GSETTINGS_SCHEMAS_PATH`, `$out/share`, GIO modules and `GI_TYPELIB_PATH`. It ended up in neither the runtime closure nor the wrapper, so it was left out.

### Runtime testing

Beyond the build, the application was exercised on x86_64-linux (Wayland session) to check that the native libraries actually resolve:

- imports SVG and DXF (`svgelements`, `ezdxf`)
- imports PNG with `--trace` (`vtracer`, `pyvips`/`libvips`)
- imports PDF (`pymupdf`/`mupdf`)
- opens the 3D view (`PyOpenGL` resolving to `libglvnd`, `GtkGLArea` context)
- exports G-code (`raygeo`) — output contains `G2`/`G3` arcs with `I`/`J` offsets, so curve fitting ran rather than emitting a flat polyline
- desktop entry and icon resolve once installed into a profile
- `pyserial` enumerates serial ports

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

### Automation/AI disclosure

Per the [automation/AI policy], disclosed separately from the commits: these expressions were written with Claude Code (claude-opus-5), which is also recorded as an `Assisted-by:` trailer on every commit. This PR description was written with the same tool. I reviewed every line, built and ran each package, and carried out the runtime testing described above myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/565514
base-commit: f8fb56f092d99f4f944df665aed4458ca6be6c62
