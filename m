From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Mon, 29 Sep 2025 22:46:52 +0000
Message-ID: <437723.c3349300646@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3349300646
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I started re-implementing `_cuda.lib.getRedistSystem`. I'm gonna need to put it in the changelog or something because the API did change.

General concerns I have now:

- document the difference (there isn't really one) between `backendStdenv.hasJetsonCudaCapability` and `flags.isJetsonBuild`
- CuPy `./pkgs/top-level/python-packages.nix` doing gross stuff to condition on cuDNN (maybe just unsupported by Thor or new releases until they finally drop support for cuDNN?)
- TensorRT `libcudla`
- `nsight_compute` and `nsight_systems` on Thor
- Usage of NCCL should be conditioned on `nccl.meta.available` and not `isJetsonBuild`
- `libcudla` -- probably shouldn't be enabled for all Jetsons as IIRC Thor doesn't have the DLA
- make sure changes to things didn't break existing builds (e.g., PyTorch et. al. still build and work with pre-13.0)
- fix up the documentation for all the various changes in this PR
