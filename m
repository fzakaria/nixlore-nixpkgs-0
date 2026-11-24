From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.mslk: drop the flydsl requirement on ROCm
Date: Tue, 24 Nov 2026 14:51:07 +0000
Message-ID: <592609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592609
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `config.rocmSupport = true`, `python3Packages.mslk` fails, and so do `xformers` (0.0.36 depends on mslk) and `vllm`:
```
Checking runtime dependencies for mslk-1.4.0-py3-none-any.whl
  - flydsl not installed
```
- mslk's `setup.py` adds `flydsl==<pin>` to `install_requires` whenever torch is a ROCm build ("FlyDSL is a mandatory ROCm-only backend"). This happens even with `MSLK_PYTHON_ONLY`.
- flydsl is not in nixpkgs.
- mslk only imports flydsl lazily: `mslk.flydsl.common.is_flydsl_available()` checks `importlib.util.find_spec("flydsl")`, and the FlyDSL ops are only picked when that returns true. Dropping the requirement just disables the FlyDSL backend.
- Fix: `pythonRemoveDeps = [ "flydsl" ];`. This changes nothing for CPU or CUDA builds; there the requirement is never added.

Found while rebuilding the ROCm 10.1 series on current master, but it doesn't depend on the ROCm version:
- series starts at https://github.com/NixOS/nixpkgs/pull/579514 (part 1), up to the switch https://github.com/NixOS/nixpkgs/pull/579527
- with this fix, xformers and vllm build and `import vllm` works on gfx906 and gfx1102 with ROCm 10.1 (smoke results in https://github.com/NixOS/nixpkgs/pull/579527)

cc @GaetanLepage

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] `mslk` with `config.rocmSupport` (ROCm torch): builds; `pythonImportsCheck` of `mslk` and `mslk.attention.fmha` passes
  - [x] `mslk` default (CPU torch): builds, imports check passes
  - [x] `xformers` and `vllm` with `config.rocmSupport`: build; `import vllm` works on gfx906 and gfx1102
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
    - built: mslk and xformers (py313, py314)
    - failed: unsloth (py313, py314), "Unsloth cannot find any torch accelerator? You need a GPU." at import. Master's unsloth (`x8ayk1fja58f`) fails the same way with `--check` on the same machine, so this is unrelated
    - skipped (broken): mistral-inference
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
Assisted-by: Claude Code (claude-opus-5-5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592609
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
