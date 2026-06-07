From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ollama: fix darwin build by disabling MLX backends
Date: Sun, 07 Jun 2026 09:16:34 +0000
Message-ID: <529076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529076
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MLX backends require xcrun metal/metalib which are unavailable in the Nix sandbox. Pass -DOLLAMA_MLX_BACKENDS="" to cmake to skip the Metal toolchain check. Core Metal/llama.cpp backend is unaffected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529076
base-commit: c8cb42421eb3e1c379134640159967b4b5e32093
