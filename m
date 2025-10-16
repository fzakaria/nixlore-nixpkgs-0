From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc_filesystem: disable new Clang 21 warning
Date: Thu, 16 Oct 2025 07:45:02 +0000
Message-ID: <452484.rc2434909897@nixpkgs.nixlore.dev>
In-Reply-To: <452484.rc2434733402@nixpkgs.nixlore.dev>
References: <452484@nixpkgs.nixlore.dev> <452484.rc2434733402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452484#discussion_r2434909897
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

pushed the version using `lib.optional` to make it a list. let me know if it's better to use the string-based version and I'll change it back to that
