From: "M-Schwab" <M-Schwab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llama-cpp: 0.4.1 -> 0.5.0
Date: Wed, 23 Sep 2026 23:29:16 +0000
Message-ID: <566353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566353
X-GitHub-Login: M-Schwab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ggml-org/llama.cpp/releases/tag/v0.5.0

`buildNumber` / `buildCommit` are updated to what `update.sh` derives for the tag (`nightly-tag.txt` = `b11146`, tag commit `7fe450e`). No packaging changes were needed.

Smoke test on x86_64-linux using `llama-cpp.override { vulkanSupport = true; }` built from this branch:
- `llama-server` loads and serves models with coherent output
- `/props` reports `build_info: b11146-7fe450e`.
- All binaries in `bin/` runs `--help`.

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

### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review wip` (diff applied onto master `085c95daf`)

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- haskellPackages.llama-cpp-hs
- local-ai
- tabby

  ✅ 5 packages built:

- llama-cpp-vulkan
- llama-cpp
- llama-cpp-cuda
- ramalama
- llama-cpp-rocm

(The three skipped packages are already `meta.broken` on master.)

**AI disclosure:** the commit was prepared with opencode + Qwen3.8-Flash-Next (see its `Assisted-by:` trailer). Verification (source hash re-fetch, `nixpkgs-review`, the smoke test above) and this PR description were done with Claude Code (Claude Opus 5.5), and I reviewed them before submitting.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566353
base-commit: 36bc03919d4c15473365a7a91dc16b7076ec344f
