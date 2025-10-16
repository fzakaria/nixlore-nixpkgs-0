From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc_filesystem: disable new Clang 21 warning
Date: Thu, 16 Oct 2025 15:53:14 +0000
Message-ID: <452484.rc2436550836@nixpkgs.nixlore.dev>
In-Reply-To: <452484.rc2435349348@nixpkgs.nixlore.dev>
References: <452484@nixpkgs.nixlore.dev> <452484.rc2435349348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452484#discussion_r2436550836
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghc_filesystem/package.nix b/pkgs/by-name/gh/ghc_filesystem/package.nix
> @@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  # https://github.com/NixOS/nixpkgs/issues/451580
> +  env.NIX_CFLAGS_COMPILE = lib.optional stdenv.cc.isClang "-Wno-error=character-conversion";

going with the string-based version and if anybody complains about overriding issues we can revisit it then
