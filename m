From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sun, 02 Nov 2025 20:32:04 +0000
Message-ID: <457424.c3478269600@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3478269600
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if #457803 approach would be preferable? As in, is it actually a good idea to propagate `stdenv.cc` in nvcc and then strip out references after the fact? I'm not entirely sure what the reasoning behind the cuda hook propagation is, but at least in my mind it makes sense that a package which depends on nvcc also depends on gcc

Well, #457803 fixes the illegitimate `cuda_nvcc` path leaks (in `nccl`'s `libnccl.so` and `onnxruntime`'s `libonnxruntime_providers_cuda.so`), but does not prevent `libonnxruntime` from depending on `cuda_nvcc` at runtime through `cuda_cudart`.

Hence, we really need both PRs to fix the `firefox` build with `cudaSupport` enabled.
