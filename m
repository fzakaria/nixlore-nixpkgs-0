From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mesh-llm, skippy-native-runtime: init at 0.80.0
Date: Thu, 08 Oct 2026 13:10:10 +0000
Message-ID: <571722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571722
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [MeshLLM](https://github.com/Mesh-LLM/mesh-llm), which pools spare GPU and CPU capacity to run LLMs across machines, and the llama.cpp runtime it loads.

I split the original PR to make it easier to review: this one has the packages. Skippy (MeshLLM's model server on its own) and the NixOS module follow in their own PRs once this is in.

The packages build the [v0.80.0 release](https://github.com/Mesh-LLM/mesh-llm/releases/tag/v0.80.0). Since nixpkgs' Cargo setup now prefers system libraries, `aws-lc` and `sqlite` come from nixpkgs instead of being built from vendored sources.

- **`skippy-native-runtime`:** MeshLLM's pinned llama.cpp plus its patch queue, built from source for at most one GPU backend (`cudaSupport`, `rocmSupport`, `vulkanSupport`, or `metalSupport` on macOS; CPU otherwise) and packaged with upstream's own script. Its own derivation rather than an `overrideAttrs` of `llama-cpp`. CUDA bundles carry `libcudart`, as upstream's do.
- **`mesh-llm`:** bundles the Nix-built `skippy-native-runtime`, whose GPU backend follows the nixpkgs config (Metal on macOS and CPU on Linux by default; `cudaSupport` or `rocmSupport`, or Vulkan by overriding `skippy-native-runtime`), so nothing is downloaded on matching hosts and each build compiles llama.cpp only once. The web console is built from source.

Packaging this led to [52 fixes merged into Mesh-LLM](https://github.com/Mesh-LLM/mesh-llm/pulls?q=is%3Apr+author%3Akleinbem+is%3Amerged), among them runtimes that keep their runpaths, the glibc check, serving without a CA bundle and a setting to start without runtime downloads.

The build runs the whole workspace test suite (12,502 tests on x86_64-linux). One test is skipped, one more on Darwin, and one tooling crate is left out, each with a comment and a reason: one test needs a runtime the workspace build doesn't give it, the Darwin one runs the setuid `/usr/bin/top`, which the sandbox refuses, and the release tool `xtask` needs git, curl and network (all under Mesh-LLM/mesh-llm#2740). With 0.80 three earlier workarounds are gone: upstream's process-supervision tests now find `sleep` on `PATH` (Mesh-LLM/mesh-llm#2939), the deadline test got more time (Mesh-LLM/mesh-llm#3018), and the llama.cpp layout test matches the pinned release again.

`passthru.tests.serve` serves a small model with the CPU runtime and checks a completion; it runs on Linux CPU builds only, since GPU runtimes require a matching device at startup and in the Darwin sandbox Metal reports a device without memory. `runtime-discovery` checks that `mesh-llm` lists its runtime and that the programs in the runtime's `tools/` are executable (upstream's `.deb` and Arch packages shipped them as `0644`, which breaks the GPU benchmark: Mesh-LLM/mesh-packaging#47). `runtime-vulkan` and `runtime-cuda` on Linux and `runtime-rocm` on x86_64-linux build the GPU runtimes and run the same check, without needing a GPU.

Built on this head across x86_64-linux, aarch64-linux and aarch64-darwin (GitHub runners): [mesh-llm, the runtime, `serve` and `client-ready` on Linux](https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44353866147), [mesh-llm and the runtime on Darwin](https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44353872334), [`runtime-discovery` and `runtime-vulkan` on Linux](https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44351367240) and [on Darwin](https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44351373662), [ROCm runtime](https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44351380410) (x86_64-linux), [CUDA runtime](https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44353878641) (Linux). On hardware, on an earlier revision: [CUDA on a Jetson Orin Nano](https://github.com/kleinbem/mesh-llm-gpu/actions/runs/44003039967) (JetPack 6), which built `mesh-llm` with CUDA, ran its tests and served a model on the GPU; CPU and Vulkan on x86_64-linux. ROCm and CUDA on x86_64 aren't tested on hardware; tests on AMD or multi-GPU hosts are welcome.

Thanks to [benthecarman/mesh-llm-nix](https://github.com/benthecarman/mesh-llm-nix), which I learned a lot from.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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

*Prepared with Antigravity (gemini-2.5-pro, Gemini 4 Carbon) and Claude Code (claude-opus-5-5); the commits carry `Assisted-by:` trailers.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571722
base-commit: 9e08c02e257974b073379b2bbef7687dac89a56a
