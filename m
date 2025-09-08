From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Mon, 08 Sep 2025 13:58:22 +0000
Message-ID: <438672.rc2330341428@nixpkgs.nixlore.dev>
In-Reply-To: <438672.rc2328384715@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.rc2328384715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2330341428
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
> @@ -22,71 +25,95 @@
> [...]
> +    (lib.cmakeBool "FETCH_POSELIB" false)
> +    (lib.cmakeBool "FETCH_FAISS" false)
> +  ]
> +  ++ lib.optionals cudaSupport [
> +    (lib.cmakeBool "CUDA_ENABLED" cudaSupport)
>      (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" (
> -      lib.strings.concatStringsSep ";" (map cudaPackages.flags.dropDots cudaCapabilities)
> +      lib.strings.concatStringsSep ";" (map cudaPackages.flags.dropDot cudaCapabilities)

This seems to be the only package that uses `dropDot` so I'll change it back to `dropDots`.
