From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easytag: fix linux / GCC 15 build
Date: Thu, 08 Jan 2026 09:34:19 +0000
Message-ID: <478006.rc2671612318@nixpkgs.nixlore.dev>
In-Reply-To: <478006.rc2671521083@nixpkgs.nixlore.dev>
References: <478006@nixpkgs.nixlore.dev> <478006.rc2671521083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478006#discussion_r2671612318
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytag/package.nix b/pkgs/by-name/ea/easytag/package.nix
> @@ -40,7 +40,12 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  NIX_LDFLAGS = "-lid3tag -lz";
> +  env = {
> +    NIX_LDFLAGS = "-lid3tag -lz";
> +    # Note: this allows id3lib to be found at configure time, and also prevents
> +    # compilation errors on Linux (GCC 15). Clang / Darwin seems to be unaffected.
> +    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-std=c17 -Wno-implicit-function-declaration";

@Aleksanaa Darwin does not compile with those CFLAGS (C++ preprocessor fails apparently) - I will use `lib.optionalString stdenv.cc.isGNU`, cleaner and more to the point, thanks!
