From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc_filesystem: disable new Clang 21 warning
Date: Thu, 16 Oct 2025 07:02:10 +0000
Message-ID: <452484.rc2434794820@nixpkgs.nixlore.dev>
In-Reply-To: <452484.rc2434733402@nixpkgs.nixlore.dev>
References: <452484@nixpkgs.nixlore.dev> <452484.rc2434733402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452484#discussion_r2434794820
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghc_filesystem/package.nix b/pkgs/by-name/gh/ghc_filesystem/package.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=character-conversion";

Good catch making it conditional on Clang. Is the space before `-W` intentional? Also, is it better (for overriding or just in general) if I instead use `lib.optional` to make `NIX_CFLAGS_COMPILE` a list instead of building it as a string?
