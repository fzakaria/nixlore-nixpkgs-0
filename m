From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: cleanup, fix cuda build
Date: Mon, 07 Sep 2026 21:32:53 +0000
Message-ID: <561033.rc3952695197@nixpkgs.nixlore.dev>
In-Reply-To: <561033.patch.c7c8399010c3@nixpkgs.nixlore.dev>
References: <561033@nixpkgs.nixlore.dev> <561033.patch.c7c8399010c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561033#discussion_r3952695197
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
> @@ -1,47 +1,96 @@
> [...]
> -    suitesparse
>      metis
> +    suitesparse
>    ];
>  
>    cmakeFlags = [
> -    "-DBUILD_SHARED_LIBS=${if enableStatic then "OFF" else "ON"}"
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" (!enableStatic))

```suggestion
    (lib.cmakeBool "BUILD_SHARED_LIBS" (!enableStatic))
    (lib.cmakeBool "USE_CUDA" cudaSupport)
```
