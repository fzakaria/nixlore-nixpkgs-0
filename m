From: "stonega" <stonega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wallshader: init at 0.1.20-unstable-2026-10-26
Date: Mon, 26 Oct 2026 06:55:53 +0000
Message-ID: <579105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579105
X-GitHub-Login: stonega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Wallshader](https://github.com/stonega/wallshader), a native GJS application using GTK 4, libadwaita and WebKitGTK to create still and animated GNOME wallpapers with Paper Shaders. Animated wallpapers use the bundled GNOME 50/51 Wayland extension.

The package pins upstream commit [382c4b2](https://github.com/stonega/wallshader/commit/382c4b216d8dd99005dbfded2300a95652bd3691), which adds Nix support after v0.1.20. It builds from source without network access, fetches Paper Shaders 0.0.81 separately with a fixed hash, and preserves its LICENSE and NOTICE. A small GLSL patch defines the zero-width image boundary for Liquid Metal imported logos.

The app and extension renderer have independent GJS runtime wrappers. The extension is installed in the standard GNOME system extension directory and is managed by the package, with no per-user copying or imperative enablement. The independent launcher also keeps the extension build identifier stable during Nix reproducibility checks. Upstream's [NixOS guide](https://github.com/stonega/wallshader/blob/382c4b216d8dd99005dbfded2300a95652bd3691/docs/implementation/nixos.md) includes declarative enablement and migration instructions.

Verification against Nixpkgs master `12bd5de30`:
- Sandboxed x86_64 build, including all 66 upstream logic tests.
- `wallshader.tests.installed`: installed launcher, extension resources, GTK/Adw/WebKit typelibs and background schema.
- Offline `--rebuild` succeeded.
- aarch64 derivation evaluation succeeded; the Nixpkgs master package has not been built on ARM locally.
- An isolated NixOS VM (GNOME 50.4, GTK 4.22.4, WebKitGTK 2.54.1) passed the installed native application and two-monitor Shell integration suites in 325.85 seconds. This uses the upstream test harness with its artifact-copy call renamed to `copy_from_machine` for the current NixOS test driver. All sessions, displays and settings are private.
- The upstream flake's separate [CI run](https://github.com/stonega/wallshader/actions/runs/40281738975) has passed package, runtime and reproducibility checks on both native x86_64 and aarch64 runners.

AI/automation disclosure: this package, commit messages and PR description were prepared with Codex (GPT-6); verification was run with Nix, Bun and upstream test scripts. The upstream author requested this contribution and chose a draft PR for subsequent manual review. It is deliberately **not ready for merge** pending that review, under the draft exception in the automation/AI policy. Both commits include `Assisted-by: Codex (GPT-6)`.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (draft exception; full human self-review pending).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579105
base-commit: cdc78168782bd688756039cc6eeb79868ce8e80b
