From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openblas: swap to CMake build to resolve duplicate symbols on aarch64
Date: Thu, 12 Mar 2026 16:09:22 +0000
Message-ID: <499299.rc2925751616@nixpkgs.nixlore.dev>
In-Reply-To: <499299.patch.a3569ecabd4e@nixpkgs.nixlore.dev>
References: <499299@nixpkgs.nixlore.dev> <499299.patch.a3569ecabd4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499299#discussion_r2925751616
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -243,51 +233,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "USE_OPENMP" false) # openblas will refuse building with both USE_OPENMP=ON and USE_THREAD=OFF
> +  ];
>  
>    doCheck = true;
> -  checkTarget = "tests";
> +
> +  # FIXME: possibly needed for compat since the Make build had headers directly in $dev/include
> +  # (cd $dev/include && ln -sf openblas/*.h .)

likely something in tree is relying on the bare version and we need this, but trying a review first.
