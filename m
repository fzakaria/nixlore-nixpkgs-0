From: "backuitist" <backuitist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-desktop: 1.7.27 -> 1.7.29
Date: Wed, 07 Oct 2026 08:08:39 +0000
Message-ID: <569544.c6033760290@nixpkgs.nixlore.dev>
In-Reply-To: <569544@nixpkgs.nixlore.dev>
References: <569544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569544#issuecomment-6033760290
X-GitHub-Login: backuitist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing! Locally, it didn't work for us, though: the addon refuses nixpkgs' `onnxruntime`. `ente-ml` enables ort's `api-28` feature, and ort 2.0.0-rc.13 rejects older runtimes in `init_from`. Loading the built addon against nixpkgs' 1.27.1 fails:
```
ort 2.0.0-rc.13 is not compatible with the ONNX Runtime binary found at
`.../onnxruntime-1.27.1/lib/libonnxruntime.so`; expected version >= '1.28.x', but got '1.27.1'
```
The same addon loads fine against 1.28.1. The desktop app has no fallback when `initOrt` fails: `ml-worker.ts` logs "Failed to load ML addon" and every ML call afterwards throws "ML is unavailable".

My guess is that your library was already indexed. Face clusters and embeddings are synced from the server (`remote-pull` in the logs), so search and faces keep working even when local inference is broken. Could you check `~/.config/ente/logs/ente.log` for `Failed to load ML addon` / `ML is unavailable`, and whether any `Indexed N files` line appears after uploading a new photo?

Also, the suggested diff installs the library under `onnxruntime/x86_64-linux/lib/`, while `ml-native.ts` looks in `onnxruntime/<process.arch>/` (`x64`). And `libonnxruntime.so` would be wrong on darwin.

I agree we should use nixpkgs' `onnxruntime`. Once #547208 or #569116 lands, I'll switch to referencing `${lib.getLib onnxruntime}/lib/libonnxruntime${stdenv.hostPlatform.extensions.sharedLibrary}` directly instead of copying it. Shall we wait for that, or merge with the pinned build and switch afterwards? One trade-off: nixpkgs' build has no WebGPU, so Linux would run ML on the CPU only. The CPU fallback works.
