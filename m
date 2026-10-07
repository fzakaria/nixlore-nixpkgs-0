From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ollama: 0.35.1 -> 0.40.0
Date: Wed, 07 Oct 2026 21:34:57 +0000
Message-ID: <571510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571510
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ollama/ollama/releases/tag/v0.40.0
Diff: https://github.com/ollama/ollama/compare/v0.35.1...v0.40.0

Updated with the package's `update.sh`: version, source hash, `vendorHash`, and the pinned llama.cpp, which goes from `b11232` to `b11351` (upstream's `LLAMA_CPP_VERSION`).

Tested on x86_64-linux, each time with a separate server on another port and an empty model store.

By hand:

- `ollama-rocm`: `ollama serve`, then `ollama run qwen2.5:0.5b` and a short conversation of three turns. The server reports `library=ROCm compute=gfx1030` for a Radeon RX 6800, loads `rocm_v7_2/libggml-hip.so`, offloads 25/25 layers to the GPU and generates at about 310 tokens/s.

Scripted:

- Built `ollama`, `ollama-rocm` and `ollama-vulkan`.
- `ollama` (CPU): `ollama pull qwen2.5:0.5b`, then `/api/generate` and `/api/chat` answer; `ollama ps` shows 100% CPU.
- `ollama-rocm` and `ollama-vulkan`: `/api/generate` and `/api/chat` answer and `ollama ps` shows 100% GPU on the same card (Vulkan through RADV).

Not tested: CUDA, Darwin, aarch64-linux, and the NixOS tests.

I used Claude Code (claude-opus-5-5) to run the update script, the builds and the scripted tests, and to write this description; I reviewed the diff and did the test listed as by hand.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571510
base-commit: 6a8196756aab924f46fe3be35e931882e0304dd1
