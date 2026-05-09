From: "kronberger-droid" <kronberger-droid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rio: 0.3.11 -> 0.4.3
Date: Sat, 09 May 2026 13:51:13 +0000
Message-ID: <518401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518401
X-GitHub-Login: kronberger-droid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates [rio](https://rioterm.com/) from 0.3.11 to 0.4.3.

- Changelog: https://github.com/raphamorim/rio/releases/tag/v0.4.0 (major rewrite), with subsequent fixes in [v0.4.1](https://github.com/raphamorim/rio/releases/tag/v0.4.1), [v0.4.2](https://github.com/raphamorim/rio/releases/tag/v0.4.2), and [v0.4.3](https://github.com/raphamorim/rio/releases/tag/v0.4.3).

### Notable upstream changes (0.4.0)

The 0.4.x series is a substantial rewrite. Highlights from the upstream release notes:

- Native Vulkan support (in addition to wgpu and macOS Metal).
- `wgpu` is now an optional Cargo feature (only required for librashader retro shader filters).
- `renderer.backend` is now restricted to `wgpu`, `metal`, or `vulkan`.
- Removed extra IR for rendering — less memory, faster operations (5–10× faster for shell output / row damage per upstream's benchmarks).
- macOS now uses Core Text for font searching and shaping; Linux uses `yeslogic-fontconfig-sys`.
- Reduced binary/app size (macOS dmg shrunk from 16 MB to ~7 MB).

> Upstream warning (quoted from the v0.4.0 release notes): *"There's a decent chance v0.4.0 may not work for many users. […] This version includes many rewrites, so I recommend checking that it works properly before updating."*

### Packaging changes

- New `nativeBuildInputs` entry: `shaderc` (provides `glslc`). The new `sugarloaf` build script compiles GLSL → SPIR-V at build time for the native Vulkan backend.
- Feature flags unchanged: still building with `--no-default-features` plus `x11` and `wayland`. The new optional `wgpu` feature is *not* enabled — the package now relies on the native Vulkan renderer on Linux. Adding a `withWgpu` toggle for librashader users could be a follow-up if there's demand.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests` (`tests.terminal-emulators.rio`, `tests.version`).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

### `nixpkgs-review` result

```
3 packages built:
rio rio.terminfo tests.config-nix-unit
```

(0 failures; `tests.config-nix-unit` is unrelated to rio.)

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518401
base-commit: f0b9b0dacd9ba64605b1dba20907c6141ee1c144
