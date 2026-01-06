From: "rafaelzaccaro" <rafaelzaccaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: CUDA runtime failure with NVIDIA 580 (CUDA 13 driver) + CUDA 12.8 toolkit
Date: Tue, 06 Jan 2026 13:31:44 +0000
Message-ID: <472447.c3714711786@nixpkgs.nixlore.dev>
In-Reply-To: <472447@nixpkgs.nixlore.dev>
References: <472447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472447#issuecomment-3714711786
X-GitHub-Login: rafaelzaccaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for me, in order for `koboldcpp` to use CUDA in 25.05 I had to:
- Override the package, explicitly telling it to enable CUDA support *and* defining the CUDA arch for my specific GPU, like so:
```nix
(koboldcpp.override {
  config.cudaSupport = true;
  cublasSupport = true;
  cudaArches = [ "sm_89" ];
  clblastSupport = false;
  vulkanSupport = true;
})
```
- Add (modify?) the `LD_LIBRARY_PATH` env var, like so: `LD_LIBRARY_PATH=/run/opengl-driver/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH} koboldcpp`

Without the 1st "fix", CUDA wouldn't even show as a backend option and kobold would use CPU (which is probably the behavior you reported). And, without the 2nd, it would crash when booting up, iirc.

Since it worked correctly on 25.05 with these tweaks, it pretty much cleared my suspicions of it being a `koboldcpp` issue, especially because 25.11 introduced a driver update.
