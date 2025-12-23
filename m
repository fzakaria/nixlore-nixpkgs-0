From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmhash: fix build regression with clang
Date: Tue, 23 Dec 2025 10:28:09 +0000
Message-ID: <473512.rc2642713556@nixpkgs.nixlore.dev>
In-Reply-To: <473512.rc2642710258@nixpkgs.nixlore.dev>
References: <473512@nixpkgs.nixlore.dev> <473512.rc2642710258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473512#discussion_r2642713556
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmhash/package.nix b/pkgs/by-name/li/libmhash/package.nix
> @@ -18,7 +18,9 @@ stdenv.mkDerivation rec {
>    patches = [ ./autotools-define-conflict-debian-fix.patch ];
>  
>    # Fix build with gcc15
> -  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
> +  env = lib.optionalAttrs stdenv.cc.isGNU {
> +    NIX_CFLAGS_COMPILE = "-std=gnu17";
> +  };

`-std=gnu17` is definitely a thing in clang. it's just that libmhash expects the c++ compiler works despite (apparently) having no c++ code, and clang errors on c++ if you pass `-std=gnu17` since that's a c std
