From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 11:47:55 +0000
Message-ID: <427944.rc2269587991@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.d844a2f11124@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.d844a2f11124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2269587991
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
> @@ -5,34 +5,38 @@
> [...]
> -  # MI200/MI300 known to work
> +  # MI100/MI200/MI300/MI350 known to work
> +  # It's safe to support a small set of targets by default; hipblaslt
> +  # is only used as backend by rocblas and torch when arch is available
>    gpuTargets ? (
>      clr.localGpuTargets or [
> -      # "gfx908" FIXME: confirm MFMA on MI100 works
> +      "gfx908"

This works but it might be slower than the hipblas kernels and not worth turning on. My initial testing with the hipblaslt torch backend and max autotune gemm turned on doesn't look good.
