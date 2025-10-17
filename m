From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 17 Oct 2025 01:11:59 +0000
Message-ID: <437723.c3413424692@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3413424692
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:

- rebased on `master`
- `cuda_cudart` and `cuda_nvml_dev` no longer symlink their stub into `lib` (in preparation for a hook to strip them after linking)
- introduced `gdrcopy`
- introduced `libnvshmem` (but not yet the Python library because what a pain that looks like)
  - building it from source instead of using the redist because source-based builds should always be preferred
  - looks like the python package, `nvshmem4py`, has dependencies on some stuff we've not yet packaged

Still need to update the `libcublasmp` package to make use of `libnvshmem`.
