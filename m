From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] whisper-cpp: 1.9.2 -> 1.9.5
Date: Wed, 07 Oct 2026 10:59:45 +0000
Message-ID: <571274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571274
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ggml-org/whisper.cpp/compare/v1.9.2...v1.9.5

Since 1.9.5 `examples/talk-llama` no longer vendors llama.cpp: it either uses a system one (`WHISPER_USE_SYSTEM_LLAMA`) or fetches it with `FetchContent`, which fails in the sandbox. As asked in review, this PR builds against our `llama-cpp`.

Two things come with that:

- Upstream forces the system ggml together with the system llama, so whisper no longer builds its own ggml. The backends come from llama-cpp, and `cudaSupport`, `rocmSupport`, `vulkanSupport` and `metalSupport` are passed on to it. Most of the GPU options in whisper-cpp are removed, including the `rocmGpuTargets` argument (nothing in nixpkgs overrides it).
- llama-cpp's libggml only looked for its backends next to the running executable, so whisper's programs found none. The first commit sets `GGML_BACKEND_DIR` in llama-cpp (the backends stay in `$out/bin`). This is also needed for ffmpeg-full, which links libwhisper.

llama-cpp is propagated because `whisper.h` includes `ggml.h` and `whisper.pc` links to libggml. The closure of whisper-cpp grows from 991 MiB to 1.1 GiB, and ffmpeg-full now pulls in llama-cpp.

Tested on x86_64-linux.

By hand:

- `whisper-cli` from `whisper-cpp-vulkan` with `large-v3-turbo` on a 30 s Spanish recording of mine: loads the Vulkan backend from llama-cpp (Radeon RX 6800, RADV) and the transcript is what I said.
- `whisper-server` `/inference` with the same recording.
- `whisper-talk-llama` with a small Qwen2.5 GGUF model: it transcribed what I said into the microphone and the model answered, running on Vulkan.

Scripted:

- Built `whisper-cpp`, `whisper-cpp-vulkan`, `whisper-cpp.override { withSDL = false; }`, `ffmpeg-full`, `oven-media-engine` and `hyprwhspr-rs`.
- Same transcript as with the vendored ggml. CPU: 7.8 s instead of 12.3 s (it now uses llama-cpp's BLAS backend). Vulkan: 1.3 s in both.
- The `whisper` filter of `ffmpeg-full` loads the backends and transcribes.

Not tested: CUDA, ROCm and Darwin (they evaluate, I cannot build them).

I used Claude Code (claude-opus-5-5) to work out the build failure, write the change, run the scripted tests and write this description; I reviewed the diff and did the tests listed as by hand.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571274
base-commit: 5db66afcdef6a3f5c385a0f06d066c1b52b890b4
