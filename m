From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.vllm: fix CUDA build
Date: Mon, 26 Oct 2026 04:28:15 +0000
Message-ID: <572573.c6408239278@nixpkgs.nixlore.dev>
In-Reply-To: <572573@nixpkgs.nixlore.dev>
References: <572573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572573#issuecomment-6408239278
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, rebased and addressed new build failures. Notable changes:

- Update PR desc. to note issues with older Nvidia drivers (see there for details)
- flashinfer-jit-cache was failing with some missing CUDA deps (building with cudaCapabilities as in PR description), so added those
- flash-attn began failing, needed to backport another upstream commit to fix with newer CUTLASS
- DeepGEMM build started failing, seemingly due to upstream refactor of the build process, so now src needs to be copied into cwd (there might be a way around this)
- DeepJIT build started failing, needed to add additional dep. on elfutils

Trying to test actually running it, though, I‘m getting CUDA OOMs during FlashInfer autotuning causing startup to fail—even when trying to aggressively alter config to reduce VRAM usage. This was working on vLLM 0.29 with a previous version of this branch (based on 3ec636362e1816bc2f0888fa0fa2c69f1bc9e504). So something seems awry. Looking at the logs for vLLM startup on the earlier working config, it looks like FlashInfer autotune doesn’t actually happen (I do see `enable_flashinfer_autotune=True` though). Haven’t looked into it deeply yet. If I start with `--no-enable-flashinfer-autotune` it works okay.
