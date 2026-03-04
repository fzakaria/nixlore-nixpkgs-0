From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atinout: move LANG into env for structuredAttrs
Date: Wed, 04 Mar 2026 16:03:55 +0000
Message-ID: <495185.rc2884654794@nixpkgs.nixlore.dev>
In-Reply-To: <495185.rc2883773068@nixpkgs.nixlore.dev>
References: <495185@nixpkgs.nixlore.dev> <495185.rc2883773068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495185#discussion_r2884654794
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atinout/package.nix b/pkgs/by-name/at/atinout/package.nix
> @@ -10,8 +10,13 @@ stdenv.mkDerivation {
> [...]
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.cc.isClang) "-Werror=implicit-fallthrough=0";
> -  LANG = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
> +  env = {
> +    LANG = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
> +  }
> +  // lib.optionalAttrs (!stdenv.cc.isClang) {
> +    NIX_CFLAGS_COMPILE = "-Werror=implicit-fallthrough=0";
> +  };

Just because I find it easier to read and it's 2 fewer lines.
If you're worried about the empty string in the `false` case, you could also use `lib.mkIf`, I guess.

In any case, it's just a matter of taste and I already approved. Feel free to merge any combination, including the current version.
