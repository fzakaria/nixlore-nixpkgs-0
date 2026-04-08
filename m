From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Wed, 08 Apr 2026 17:41:38 +0000
Message-ID: <507754.c4208249149@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4208249149
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst Opened a PR on your branch: https://github.com/philocalyst/nixpkgs/pull/1

**What it does:**

1. **Cross-platform FOD hash** — `bun install --cpu="*" --os="*"` fetches all platform variants so the hash is identical on Linux and macOS. This should fix the darwin eval failures. Two small TypeScript helpers (`canonicalize-node-modules.ts`, `normalize-bun-binaries.ts`) canonicalize bun's internal symlinks for reproducibility — same approach as the `opencode` package in nixpkgs.

2. **`rustPlatform.bindgenHook`** instead of manual `LIBCLANG_PATH` / `BINDGEN_EXTRA_CLANG_ARGS` — the hook reads include paths from the cc-wrapper which already handles `libc.dev` correctly. Simpler and avoids the class of bugs we hit earlier.

Regarding bun2nix from my earlier comments — it's not actually in nixpkgs yet (tracked in NixOS/nixpkgs#376299, blocked by upstream bun lacking `--offline` support). The `--cpu="*" --os="*"` approach is what other bun packages in nixpkgs use today (e.g. `opencode`). Added a TODO for when `bun.fetchDeps` eventually lands.

Tested: builds and runs on NixOS x86_64-linux with Vulkan GPU acceleration, all models work.
