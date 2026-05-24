From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Sun, 24 May 2026 05:38:01 +0000
Message-ID: <522847.rc3293954155@nixpkgs.nixlore.dev>
In-Reply-To: <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3293954155
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -375,6 +377,10 @@ pipe
>  
>          NIX_LDFLAGS = optionalString hostPlatform.isSunOS "-lm";
>  
> +        NIX_CFLAGS_COMPILE = optionalString (
> +          hostPlatform.isDarwin && langAda
> +        ) "-isysroot ${apple-sdk_15.sdkroot}";

Can we get away with gating this on `stdenv.cc.cc.isAlireGNAT` as well? Or is it required for every build because of the problems with gnat build with apple sdk 14?
