From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: 1.9.2 -> 1.9.5
Date: Wed, 07 Oct 2026 12:02:45 +0000
Message-ID: <571274.c6037486770@nixpkgs.nixlore.dev>
In-Reply-To: <571274@nixpkgs.nixlore.dev>
References: <571274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571274#issuecomment-6037486770
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at this. I tried exactly that (`llama-cpp` in `buildInputs` plus `WHISPER_USE_SYSTEM_LLAMA=ON`) and it builds, but whisper itself stops working:

- `WHISPER_USE_SYSTEM_LLAMA=ON` forces `WHISPER_USE_SYSTEM_GGML=ON` in the top-level `CMakeLists.txt`, so whisper no longer builds its own ggml and everything links against llama-cpp's `libggml`.
- That ggml is built with `GGML_BACKEND_DL` and looks for its backends next to the running executable (they live in llama-cpp's `bin/`), so from whisper's binaries it finds none: `whisper-cli` reports `backends = 0` and aborts with `GGML_ASSERT(device) failed`. Same for `whisper-cpp-vulkan`, which would also need a llama-cpp built with Vulkan.

So using the system llama-cpp seems to need more than this bump: a backend directory that works from other packages, and passing the GPU options through to llama-cpp. I see three ways forward and am happy to do whichever you prefer:

1. Keep this PR as is (llama.cpp source only for `whisper-talk-llama`, whisper keeps its own ggml).
2. Do not build `whisper-talk-llama` for now, and bring it back once the system route works.
3. Go the system llama-cpp/ggml route properly, in this PR or a follow-up.

(English is not my first language; Claude helped me investigate this and write the reply.)
