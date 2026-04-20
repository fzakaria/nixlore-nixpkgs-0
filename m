From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Mon, 20 Apr 2026 08:52:12 +0000
Message-ID: <498612.r4138563772@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#pullrequestreview-4138563772
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work! I believe that the egl stuff is mostly orthogonal to `nvidia_dc` and should be decoupled from `datacenter`. Note that I haven't run your code yet and that this is a very quickly made review, but I believe that there are some blockers, e.g.,

1. The new `kernel-modules.nix` attempts to build from the source root using generic targets (modules), whereas the previous method explicitly descended into `kernel/`,  so my read is that `sourceRoot` must be adjusted, or a custom build phase added since the change looks likely to break proprietary module builds.
2. The update ties `hardware.nvidia.datacenter.enable` to `hardware.nvidia.open` but open modules are only supported on Turing+ GPUs. Older architectures (Maxwell, Pascal, Volta) and mixed deployments require proprietary modules. I think it would be prudent to add assertions and documentation.
3. https://github.com/NixOS/nixpkgs/issues/334180 shows that `nvidia-uvm` fails to load correctly with open modules, breaking CUDA initialization. I would like to see regression testing to catch this kind of problems since this matters more for `datacenter` than desktop.
4. Another concern is the dropped build flag (`NV_BUILD_SUPPORTS_HMM`), which previously was set `1`, which could be important for HPC systems. Please confirm that this is intentional and safe.
