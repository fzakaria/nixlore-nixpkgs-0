From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 14 Jan 2026 09:48:35 +0000
Message-ID: <470035.rc2689724666@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2689724666
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unified-runtime.nix b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
> @@ -0,0 +1,166 @@
> [...]
> +  ocl-icd,
> +  hdrhistogram_c,
> +  gtest,
> +  pkg-config,
> +  lit,
> +  filecheck,
> +  rocmPackages ? { },
> +  rocmGpuTargets ? lib.optionalString (rocmPackages != { }) (

Same as last time
```suggestion
  rocmGpuTargets ? lib.optionalString (rocmPackages ? clr.gpuTargets) (
```
