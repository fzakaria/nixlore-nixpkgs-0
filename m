From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Fri, 07 Aug 2026 06:00:41 +0000
Message-ID: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260807060041.yzZAmBYA0plg80dO_uqw5f_mZCj5geV2vkFEVkS26nM@z>

## 1. Summary / Motivation

This PR extends the `services.comfyui` NixOS module with a declarative interface for the things every ComfyUI setup manages by hand today:

- **Models** (multi-GB checkpoints, LoRAs, upscale models): users currently `wget`/`curl` them into `/var/lib/comfyui/models/<type>/` manually — no hash verification, no reproducibility, no declarative record of what is installed.
- **Custom nodes** (community extensions loaded from `custom_nodes/`): installed by hand or by the in-app Manager, which `git clone`s into the state directory at runtime.
- **Node dependencies** (Python packages custom nodes import at runtime): unsatisfiable declaratively, because ComfyUI's wrapper explicitly unsets `PYTHONPATH`.
- **Hardware acceleration selection**: the package's CUDA support and the server's `--cpu` flag were previously left to global `nixpkgs.config.cudaSupport` and manual `extraArgs`, with no single switch.

The PR adds four options — `models`, `customNodes`, `extraPackages`, `acceleration` — that make the above declarative, reproducible, and hash-verified, while remaining fully optional and backward compatible.

## 2. New options

### `services.comfyui.models`
```nix
services.comfyui.models = [{
  name = "RealESRGAN_x4plus_anime_6B.pth";
  url = "https://github.com/xinntao/Real-ESRGAN/releases/download/v0.2.2.4/RealESRGAN_x4plus_anime_6B.pth";
  hash = "sha256-…"; # nix-prefetch-url
  installPaths = [ "upscale_models" ];
}];
```
- Models are fetched at **build time** with `pkgs.fetchurl` and symlinked into `/var/lib/comfyui/models/<installPath>/<name>`.
- **They are deliberately not packaged in nixpkgs**: a model as a `pkgs.*` member would enter the official binary cache (multi-GB per model — not acceptable for the community). Fetching from module config keeps the download local to the user's store only.
- `installPaths` accepts a string or a list (`coercedTo`), so a single directory can be written plainly. Directory names are validated to be single-level (`[A-Za-z0-9_-]`, no `/`, `.`, `..`).

### `services.comfyui.customNodes`
```nix
services.comfyui.customNodes = with pkgs.comfyui-custom-nodes; [ comfyui-manager ];
```
- Each entry is a custom node **package** (source tree + patches + Python dependency declarations). The module symlinks it into `/var/lib/comfyui/custom_nodes/<name>` at service start and merges its `passthru.comfyui.pythonDeps` into ComfyUI's Python environment at build time.
- The required contract is minimal: node source at the `$out` root (so `$out/__init__.py` exists), `passthru.isComfyUICustomNode = true`, and an optional `passthru.comfyui.pythonDeps = ps: [ ... ]` function.
- Directory name: defaults to the package's `pname`. Set `passthru.comfyui.installName` only when a specific directory name is required (e.g. nodes that other nodes import by absolute path).

### `services.comfyui.extraPackages`
```nix
services.comfyui.extraPackages = with pkgs.python314Packages; [ comfyui-manager ];
```
- Adds packages to ComfyUI's Python environment. This is the escape hatch for node dependencies that are not expressed via `customNodes` `pythonDeps` (e.g. packages used directly, or PyPI-form nodes).
- `customNodes`' `pythonDeps` are merged automatically; both paths share the same override mechanism.

### `services.comfyui.acceleration`
```nix
services.comfyui.acceleration = "cuda"; # or "cpu", or null (default)
```
- `null` (default): follow the global `nixpkgs.config.cudaSupport` and any existing `services.comfyui.package` overrides — no behavior change.
- `"cpu"`: disable CUDA on the package and pass `--cpu` to the server. ComfyUI aborts on CUDA-detection failure on machines without a GPU, so this is the switch for CPU-only machines.
- `"cuda"`: enable CUDA support on the package. ComfyUI selects the CUDA device automatically, so no extra flag is added — this keeps the two branches consistent: `--cpu` is injected *only* for `"cpu"`.

## 3. Custom node package design

### Why packages, and why a `pkgs.comfyui-custom-nodes` collection

Custom nodes are just source trees loaded from `custom_nodes/`; most cannot run or be tested standalone. Yet modeling them as **Nix packages** gives us the two things hand-installation lacks: dependency declarations and content-addressed, GC-able sources.

The example `comfyui-manager` package lives under the new top-level collection `pkgs.comfyui-custom-nodes` (path `pkgs/servers/comfyui/custom-nodes/`), mirroring `pkgs.home-assistant-custom-components` — the established pattern for "host application plugin collection" top-level attrsets.

> Why not `pkgs.comfyuiPackages`? The `*Packages` suffix conventionally means "the whole ecosystem/toolchain", not "a host application's plugin category". The descriptive flat-collection form is the canonical shape for plugins.

### Why dependency injection via `passthru.comfyui.pythonDeps`

ComfyUI's wrapper explicitly unsets `PYTHONPATH` (`--unset NIX_PYTHONPATH --unset PYTHONPATH`), so the home-assistant "inject via PYTHONPATH" trick does not work here. Instead the module rebuilds the package's Python environment with the custom nodes' `pythonDeps` merged in — the same mechanism the package already uses for its own `appDependencies`.

The `pythonDeps` function is resolved lazily by the module against ComfyUI's own (overridden) `python3Packages`, so dependencies always come from the same package set as ComfyUI's environment (no `buildEnv` conflicts).

The `comfyui-manager` example declares twelve dependencies; the four imported by its `prestartup_script.py` at startup (`gitpython`, `toml`, `rich`, `chardet`) suppress the runtime `pip install` fallback entirely — a runtime `pip install` cannot work in a read-only store. The rest align with the top-level imports of the node's `glob/*.py` / `__init__.py` and with the nixpkgs `comfyui-manager` python package dependencies.

### Why no `name` field in `customNodes`

`services.comfyui.customNodes` takes a plain list of packages (like home-assistant's `customComponents`), not `{ name, package }` records. The directory name is derived from the package itself — `passthru.comfyui.installName` falling back to `pname` — so users write only `[ comfyui-manager ]`.

## 4. Non-declarative coexistence (both modes)

The module keeps the door open for hand-installed files:

- Files placed manually under `/var/lib/comfyui/models/<type>/` and directories under `/var/lib/comfyui/custom_nodes/` are **left untouched**.
- On start, only symlinks pointing into `/nix/store` are removed and rebuilt (the declaratively managed entries); everything else survives.

## 5. `withManager` removed

While adding `services.comfyui.customNodes` and `extraPackages`, I removed the `withManager` package parameter (not in any stable release yet):

- it was not functional on its own: neither the `comfyui` wrapper nor the module's `extraArgs` passed `--enable-manager`, so it only added `comfyui-manager` to the Python environment without activating it;
- it hardcoded a single package, which was ambiguous and duplicated what the generic `extraPackages` interface now does — use `services.comfyui.extraPackages = with pkgs.python314Packages; [ comfyui-manager ]` plus `extraArgs = [ "--enable-manager" ]` for the PyPI form, or declare `ComfyUI-Manager` via `services.comfyui.customNodes` for the repo form.

## 6. Testing

New NixOS test `nixos/tests/comfyui.nix` (registered in `all-tests.nix`), each of the four new options has direct coverage:

- `acceleration = "cpu"` → asserts `--cpu` is injected into the server args (`systemctl cat comfyui | grep -- --cpu`);
- `models` → fake model via `file://` URL + SRI hash, symlinked into `/var/lib/comfyui/models/checkpoints/`, pointed into `/nix/store`;
- `customNodes` → fake node with `WEB_DIRECTORY = "js"` symlinked into `custom_nodes/` via `installName`, a second fake node without `installName` asserting the `pname` fallback, and the frontend actually served (`curl /extensions/Fake-Custom-Node/fake.js`);
- `extraPackages` → `flask` (not in ComfyUI's `appDependencies`) injected and importable from the resulting Python environment;
- non-declarative coexistence: a manually dropped file survives a service restart while the declarative symlink is rebuilt.

The test is registered in `all-tests.nix` and hooked to the package via `comfyui.passthru.tests.comfyui` (per the nixos/README "New modules" checklist).

## 7. Module documentation

Added `nixos/modules/services/misc/comfyui.md` and wired it up with `meta.doc` (the init commit did not ship one; the new options deserve documented entry points).

## 8. Release notes

Added a `services.comfyui` entry to the 26.11 release notes (`nixos/doc/manual/release-notes/rl-2611.section.md`) mentioning the four new options.

> Happy to add any of you as reviewers/maintainers of the new options if you'd like.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/550095
base-commit: 9bab134d67827b5815167912be80685400329d08
