From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: disable installCheck on aarch64-linux when cudaSupport is enabled
Date: Wed, 28 Jan 2026 14:53:27 +0000
Message-ID: <484719.c3811757527@nixpkgs.nixlore.dev>
In-Reply-To: <484719@nixpkgs.nixlore.dev>
References: <484719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484719#issuecomment-3811757527
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure we should disable this, I recently experienced the same issue, which was a real one, and had to make alter the LD_LIBRARY_PATH to fix the issue.

The issue is that (in general*), the driver path (`/run/opengl-driver/`) is not accessible from within the nix sandbox.
This means that any executable that will try to `dlopen` `libcuda.so` when started cannot be run in the sandbox.
Now, I agree, this prevents us from knowing whether the package is properly packaged, with the right injection of the driver path.
The best practice is to create a `passthru.gpuCheck` for that, so that it can be run in the [relevant Hydra jobset](https://hydra.nixos-cuda.org/jobset/nixos-cuda/cuda-gpu-checks-unstable), with access to a physical GPU.
