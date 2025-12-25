From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Thu, 25 Dec 2025 04:08:54 +0000
Message-ID: <469378.c3690837450@nixpkgs.nixlore.dev>
In-Reply-To: <469378@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#issuecomment-3690837450
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like help testing the ISA compatibility patches as I've switched to Strix Halo and I need a day or two to re-setup my RDNA2 GPU for testing. I've put my changes in my [`rocm-7-isa-compat`](https://github.com/GZGavinZhao/nixpkgs/tree/rocm-7-isa-compat) branch.

I've tried to make an [`impureTest` ](https://github.com/GZGavinZhao/nixpkgs/blob/715310b3a2d915bff9eaf2571af5264950f6edac/pkgs/development/rocm-modules/clr/default.nix#L275) to test ISA compatibility, but I'm unable to figure out how to run the tests. If anyone here has one of the following GPUs:
- Any `gfx101*` GPU that is NOT `gfx1010`
- Any `gfx103*` GPU that is NOT `gfx1030`
- `gfx902`, `gfx906`, `gfx909`, or `gfx90c`

Can you please checkout the branch and either:
- Run the impure test `isa-compat` if you know how to run the test. Remember to replace `lib.fakeHash` with the actual hash in the output.
- Run `nix shell .#rocmPackages.clr`, and in that shell:
  - Clone https://github.com/ROCm/HIP-Examples and enter `vectorAdd` directory.
  - Run `amdclang++ -x hip -o vectoradd --offload-arch=gfx900 --offload-arch=gfx1010 --offload-arch=gfx1030 vectoradd_hip.cpp`
  - Run the resulting `vectoradd` executable.
