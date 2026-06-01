From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrunfw: fix build failure when cross compiling to aarch64-linux
Date: Mon, 01 Jun 2026 19:23:39 +0000
Message-ID: <526447.rc3336609709@nixpkgs.nixlore.dev>
In-Reply-To: <526447.patch.4c2ddf0c8f05@nixpkgs.nixlore.dev>
References: <526447@nixpkgs.nixlore.dev> <526447.patch.4c2ddf0c8f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526447#discussion_r3336609709
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrunfw/package.nix b/pkgs/by-name/li/libkrunfw/package.nix
> @@ -56,17 +60,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "SEV=1"
>    ]
>    ++ lib.optionals (variant == "tdx") [
>      "TDX=1"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
> +    "HOSTLDFLAGS=-L${lib.getLib buildPackages.elfutils}/lib"
>    ];

This means we should move/add elfutils to depsBuildBuild?
