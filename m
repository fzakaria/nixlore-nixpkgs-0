From: "KanagawaMarcos" <KanagawaMarcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ntsc-rs: init at 0.9.6
Date: Mon, 21 Sep 2026 17:54:28 +0000
Message-ID: <565615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565615
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [ntsc-rs](https://ntsc.rs/) 0.9.6, an analog video / VHS effect for images and videos. It emulates the artifacts of composite video and VHS — chroma noise, dot crawl, ringing, head-switching noise, tracking error — and renders them in real time.

It is a Rust reimplementation of [ntscqt](https://github.com/JargeZ/ntscqt), which in turn ports [composite-video-simulator](https://github.com/joncampbell123/composite-video-simulator). Upstream also ships OpenFX and After Effects plugins; this PR packages the two Linux programs:

| Executable | |
| --- | --- |
| `ntsc-rs-standalone` | egui/wgpu GUI, `meta.mainProgram` |
| `ntsc-rs-cli` | command line renderer |

### Notes for reviewers

A few things in this expression are not obvious, so here is the reasoning:

- **Only the `gui` crate is built.** The workspace also contains `openfx-plugin`, which needs the `openfx` git submodule that the release tarball does not carry, and `ae-plugin`, which is not useful on Linux. `cargoBuildFlags` restricts the build to `ntsc-rs-standalone` and `ntsc-rs-cli` — the same two binaries upstream's own Linux CI job publishes. A third binary, `ntsc-rs-launcher`, is deliberately not installed: it only exists to spawn `ntsc-rs-standalone.exe` on Windows.

- **`meta.license` is GPL-3.0, not the tri-license in the repository root.** The root carries `LICENSE-MIT`, `LICENSE-ISC` and `LICENSE-APACHE-2.0`, which cover the `ntscrs` library crate. The standalone GUI packaged here is `crates/gui`, which declares `license = "GPL-3.0"` and ships its own `crates/gui/LICENSE` with the GPLv3 text.

- **The GStreamer plugin path has to be wrapped, and this is load-bearing.** Without it `ntsc-rs-cli` fails at startup with `Failed to find element factory with name 'decodebin'` — the binary links against the GStreamer libraries but finds no plugins. The plugin set is the one [upstream's install instructions](https://ntsc.rs/docs/standalone-installation/) ask for: base, good, bad, ugly and libav.

- **`vulkan-loader` is in the rpath because the GUI renders through wgpu.** Neither this nor the winit libraries appear in the binary's `DT_NEEDED`; they are dlopened. Without `libvulkan.so.1`, wgpu cannot reach its preferred backend and the GUI exits with `No suitable graphics adapter found`. Found by tracing the loader with `LD_DEBUG=libs`.

- **`platforms` is `linux`.** Upstream supports macOS too, but `postFixup` uses `patchelf`, and I have no Darwin machine to verify on.

### Runtime testing

- upstream's test suite runs during the build (`cargoTestFlags` covers `ntsc-rs` and `ntsc-rs-gui`)
- `ntsc-rs-cli -i in.png -o out.mp4 --duration 2` renders a 320x240 H.264 file of 60 frames, which `ffprobe` reads back cleanly and whose frames visibly carry the effect — so the full GStreamer pipeline (demux, decode, effect, encode, mux) works
- `ntsc-rs-standalone` opens and renders on an x86_64-linux desktop session
- the desktop entry and icon resolve once installed into a profile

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

Per the [automation/AI policy], disclosed separately from the commits: this expression was written with Claude Code (claude-opus-5), which is also recorded as an `Assisted-by:` trailer on every commit. This PR description was written with the same tool. I reviewed every line, built the package, and carried out the runtime testing described above myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/565615
base-commit: a251c42236bbff9f870fcdc513dac5873009c304
