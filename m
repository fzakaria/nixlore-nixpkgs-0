From: "buck" <buck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: fix ROCm support by using GGML_HIP cmake flag
Date: Sun, 22 Nov 2026 01:02:55 +0000
Message-ID: <559420.c7071947037@nixpkgs.nixlore.dev>
In-Reply-To: <559420@nixpkgs.nixlore.dev>
References: <559420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559420#issuecomment-7071947037
X-GitHub-Login: buck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this get a `backport release-26.05` label? The stable branch still has `GGML_HIPBLAS` (whisper-cpp 1.8.4), so `whisper-cpp.override { rocmSupport = true; }` on nixos-26.05 silently builds CPU-only: the ROCm deps are pulled in, but `whisper-cli` finds no GPU and runs on the CPU.

Tested on nixos-26.05 (9bb52223f4f6) with a Radeon Pro W6800 (gfx1030), ROCm 7.2.3:

- as shipped: CPU only
- with just this one-line change applied via `overrideAttrs`: `load_backend: loaded ROCm backend ... libggml-hip.so`, `using ROCm0 backend`; 60 s of audio with ggml-medium in 3.6 s

The commit should cherry-pick cleanly onto release-26.05; the line is unchanged there.
