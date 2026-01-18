From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.exllamav2: init at 0.3.2; python3Packages.exllamav3: init at 0.0.20
Date: Sun, 18 Jan 2026 00:07:11 +0000
Message-ID: <481121.rc2701878975@nixpkgs.nixlore.dev>
In-Reply-To: <481121.rc2701829571@nixpkgs.nixlore.dev>
References: <481121@nixpkgs.nixlore.dev> <481121.rc2701829571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481121#discussion_r2701878975
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    CUDA_HOME = symlinkJoin {
> +      name = "cuda-redist";
> +      paths = with cudaPackages; [
> +        cuda_cudart # cuda_runtime.h
> +        cuda_nvcc
> +      ];
> +    };
> +    TORCH_CUDA_ARCH_LIST = "8.9+PTX;8.9";

```
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 315204; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 315208; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 315212; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 315216; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 315220; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 315224; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 315228; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 315232; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 316329; error   : Feature 'cp.async.commit_group' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 316360; error   : Feature 'cp.async' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 316381; error   : Feature 'cp.async' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 316433; error   : Feature 'cp.async.commit_group' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 316442; error   : Feature 'cp.async.wait_group' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 317256; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 317260; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 317264; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 317268; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 317272; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 317276; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 317280; error   : Feature '.m16n8k16' requires .target sm_80 or higher
       > ptxas /build/tmpxft_00000355_00000000-10_exl3_comp_unit_1.compute_75.ptx, line 317284; error   : Feature '.m16n8k16' requires .target sm_80 or higher
```

Compiling fails with cudaCapabilities sadly
