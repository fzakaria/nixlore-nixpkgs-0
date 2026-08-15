From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.vllm-metal: init at 0.3.0-unstable-2026-08-24
Date: Sat, 15 Aug 2026 21:40:36 +0000
Message-ID: <553128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553128
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will open multiple PRs to separate Metal toolchain addition, Darwin sandbox fixes... until only the addition of vllm-metal is left here. Please feel free to give feedback as this progresses.

https://docs.vllm.ai/projects/vllm-metal/

- Add metal-toolchain derivation (requireFile-based Xcode Metal toolchain)
- Add metal-cpp multi-version package matching Xcode releases
- Add config.metalSupport option to nixpkgs config (like cudaSupport/rocmSupport)
- Add metalSupport parameter to mlx, mlx-lm, mlx-vlm, and vllm for config-based gating of Metal builds, import checks, and tests (Metal device unavailable in sandbox)
- Add vllm-metal plugin derivation with from-source C++/Metal shader build and update script for versioning
- vllm depends on vllm-metal when metalSupport

Blocked by #549327

## Testing

A runtime overlay patching `prefix_match_unit` → `hash_block_size` in `vllm_metal/platform.py` and `scheduler_output.kv_cache_block_copies` → `[]` in `vllm_metal/v1/model_runner.py` is needed (vllm 0.24 vs 0.26 incompatibility) (#549327)
```shell
VLLM_HOST_IP=127.0.0.1 nix run --impure --expr '
  let
    pkgs = import ./. { config.metalSupport = true; config.allowUnfree = true; };
  in
  pkgs.python313Packages.overrideScope (self: super: {
    vllm-metal = super.vllm-metal.overridePythonAttrs (old: {
      postPatch = (old.postPatch or "") + '\'\''
        substituteInPlace vllm_metal/platform.py \
          --replace-fail "cache_config.prefix_match_unit" "cache_config.hash_block_size"
        substituteInPlace vllm_metal/v1/model_runner.py \
          --replace-fail "scheduler_output.kv_cache_block_copies" "[]"
      '\'\'';
    });
  })
' vllm -- serve mlx-community/Llama-3.2-1B-Instruct-4bit --max-model-len 2048 --port 8125
```
Query it:
```shell
curl -s http://127.0.0.1:8125/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "mlx-community/Llama-3.2-1B-Instruct-4bit",
    "messages": [
      { "role": "user", "content": "Hello World!" }
    ],
    "max_tokens": 10
  }'
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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

Assisted-by: OpenCode (GLM 5.2)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553128
base-commit: c14c0cf36ce1b4c85ce262a997d9325d92ee66f2
