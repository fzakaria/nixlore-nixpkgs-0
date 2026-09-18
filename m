From: "reu" <reu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bend2: init at 2.0.5
Date: Fri, 18 Sep 2026 00:55:49 +0000
Message-ID: <564391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564391
X-GitHub-Login: reu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Bend 2 (https://bend-lang.com), a dependently typed, affine language with a proof checker that compiles to parallel CPU and GPU (CUDA, Metal) programs.

This is a new attribute rather than an update of `bend`: the existing `bend` package is Bend 1 from HigherOrderCO, a Rust/HVM implementation with a different language and different maintainers. Bend 2 is a rewrite in TypeScript (run by bun, no build step) that shells out to clang when asked to build a native binary. Sharing the attribute would make the 0.2 -> 2.0 jump look like an update of the same program, which it is not.

Packaging notes:

- Source is upstream's versioned release tarball, which ships a sha256 in their manifest. Upstream's git history is rewritten on every release (main is a single orphan commit), so a GitHub rev is not a durable source.
- No dependencies to fetch: the CLI runs `bend2/main.ts` under bun directly. The package is a wrapper that puts `llvmPackages.clang` on PATH, which `bend -o` needs to compile the emitted C.
- With `cudaSupport`, `CUDA_HOME` points at a `symlinkJoin` of `cuda_cudart` and `cuda_nvrtc`, and the driver's lib dir is added to `LIBRARY_PATH` so the emitted program links `-lcuda` against the real driver. Bend reads `CUDA_HOME` since 2.0.5.
- `versionCheckHook` runs `bend --version`.

Tested on x86_64-linux (NixOS, RTX 3060 Ti):

- `bend --version`, `bend guide`, checking and running a `.bend` file.
- `bend file.bend -o bin` builds a native binary that runs.
- With `cudaSupport = true`, a `!` program builds, writes its `.gpu` program, and runs on the device (verified with `nvidia-smi dmon`, 100% SM), with the same output as the CPU run.

On aarch64-darwin (macOS 26, nix clang 21): the build, `bend --version`, checking a file and a plain `bend -o` all work. The Metal lane of `bend -o` failed against the default 14.4 SDK, since Bend's generated Objective-C uses `MTLCompileOptions.mathMode`, a macOS 15 API. The wrapper now sets `DEVELOPER_DIR` to `apple-sdk_15` on darwin, which the nix clang wrapper honors at runtime. Re-test of the Metal lane with that change is pending.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

Also verified: `versionCheckHook` passes in the sandbox, and the update script was exercised through `maintainers/scripts/update.nix` after downgrading the file to 2.0.4 with a fake hash; it restored 2.0.5 and the correct hash byte for byte.

Automation disclosure: the package expression, the commits and this PR description were drafted with Claude Code (Claude Fable 5.1), which also ran the builds and the tests above. The commits carry `Assisted-by:` trailers. Opened as a draft until the maintainer has reviewed the output; it will be marked ready after that review.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564391
base-commit: 6cb9321d12ab3e602726fc8a1004d327d05f1be0
