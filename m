From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _4ti2: fix cross-compiles and parallel builds
Date: Wed, 19 Aug 2026 21:23:18 +0000
Message-ID: <554385.rc3816822002@nixpkgs.nixlore.dev>
In-Reply-To: <554385.patch.e7207d878e12@nixpkgs.nixlore.dev>
References: <554385@nixpkgs.nixlore.dev> <554385.patch.e7207d878e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554385#discussion_r3816822002
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_4/_4ti2/package.nix b/pkgs/by-name/_4/_4ti2/package.nix
> @@ -37,7 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
>      gmp
>    ];
>  
> -  enableParallelBuilding = true;
> +  preBuild = ''
> +    buildFlagsArray+=("-j $NIX_BUILD_CORES")
> +  '';

```suggestion
  enableParallelBuilding = true;
  enableParallelInstalling = false;
```
