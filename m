From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zvbi: fix build with `pkgsLLVM`
Date: Tue, 08 Sep 2026 05:37:52 +0000
Message-ID: <552707.rc3954674258@nixpkgs.nixlore.dev>
In-Reply-To: <552707.rc3953119834@nixpkgs.nixlore.dev>
References: <552707@nixpkgs.nixlore.dev> <552707.rc3953119834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552707#discussion_r3954674258
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
> @@ -37,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
>      libintl
>    ];
>  
> +  env = lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.cc.isClang) {

Iirc I tested and Gcc didnt compile with this flag on.
