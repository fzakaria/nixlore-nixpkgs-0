From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spla: modernize
Date: Mon, 05 Oct 2026 09:49:27 +0000
Message-ID: <570071.rc4182683644@nixpkgs.nixlore.dev>
In-Reply-To: <570071.patch.924b49f38677@nixpkgs.nixlore.dev>
References: <570071@nixpkgs.nixlore.dev> <570071.patch.924b49f38677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570071#discussion_r4182683644
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spla/package.nix b/pkgs/by-name/sp/spla/package.nix
> @@ -68,28 +69,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DCMAKE_INSTALL_LIBDIR=lib"
> -    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
> +    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
>    ]
> -  ++ lib.optional (gpuBackend == "cuda") "-DSPLA_GPU_BACKEND=CUDA"
> -  ++ lib.optionals (gpuBackend == "rocm") [ "-DSPLA_GPU_BACKEND=ROCM" ];
> +  ++ lib.optionals (gpuBackend == "cuda") [ (lib.cmakeFeature "SPLA_GPU_BACKEND" "CUDA") ]

Why `optionals` here instead of `optional`?
