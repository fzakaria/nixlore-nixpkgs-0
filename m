From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.30.4 -> 0.30.5
Date: Thu, 04 Jun 2026 23:20:16 +0000
Message-ID: <528150.c4626816933@nixpkgs.nixlore.dev>
In-Reply-To: <528150@nixpkgs.nixlore.dev>
References: <528150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528150#issuecomment-4626816933
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up: pushed `ollama: fix darwin build for 0.30.5` (bba51cb) after building on a real Intel Mac (macOS 15.6.1). Surfaced two darwin-only issues that were latent on master:

1. The conditional `postPatch` removed three test files that no longer exist in v0.30.5 (`ml/backend/ggml/ggml_test.go`, `ml/nn/pooling/pooling_test.go`, `model/models/nemotronh/model_omni_test.go`). With the bump alone, `rm` failed and aborted patchPhase on darwin.
2. `preFixup` ran `patchelf --shrink-rpath` unconditionally; patchelf is ELF-only, so darwin Mach-O dylibs broke fixup. Gated on `stdenv.hostPlatform.isLinux`.

Verified:
- `nix-build -A ollama` on x86_64-darwin → `/nix/store/.../ollama-0.30.5`, checkPhase green (including `x/models/gemma4`)
- `nix-build -A ollama-cuda` / `nix-build -A ollama-vulkan` on x86_64-linux still green
- Live on workstation under the ollama systemd service via runtime drop-in; `gemma4:12b` loads without the v0.30.4 floating-point crash

Could you apply the `backport release-26.05` label when reviewing? The divide-by-zero crash this fixes is user-visible on the stable branch.
