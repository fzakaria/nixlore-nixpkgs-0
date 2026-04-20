From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nvidia, linuxPackages.nvidia-x11: split proprietary kernel modules, use source-built ICDs, write params via modprobe
Date: Mon, 20 Apr 2026 09:27:33 +0000
Message-ID: <498612.c4279399845@nixpkgs.nixlore.dev>
In-Reply-To: <498612@nixpkgs.nixlore.dev>
References: <498612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498612#issuecomment-4279399845
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo
Thanks for the review. I'd like to clarify a few points regarding your concerns:

1. `nvidia_x11.modsrc` is actually a copy of the `kernel` directory from the extracted source, not the root directory of the proprietary driver. At the kernel module level, the proprietary and open-source drivers share almost the exact same architecture. When compiling from NVIDIA's open-source repository, the Makefile simply compiles the additional source code into object files (similar to the proprietary `o_binary` files). The remaining build steps are practically identical.

2. I have no intention of altering the underlying logic here. The related changes were only made to prevent an infinite recursion caused by the newly added `hardware.nvidia.branch` option. Even before this PR, `hardware.nvidia.enable` was already bound to `datacenter.enable` via the `nvidia_x11` value.

3. I am unable to reproduce the issue with `nvidia_uvm`. I am currently running this PR on my own machine with the open-source kernel modules enabled, and `lsmod` confirms that `nvidia_uvm` is loaded normally.

4. I cannot find any documentation regarding `NV_BUILD_SUPPORTS_HMM`, nor can I find any references to it being used in NVIDIA's open-source kernel modules. Could you please confirm if this build flag is actually meaningful or required here?
