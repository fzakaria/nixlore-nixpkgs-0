From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 00:59:41 +0000
Message-ID: <506793.rc3036243451@nixpkgs.nixlore.dev>
In-Reply-To: <506793.patch.d6d58a85e1bf@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev> <506793.patch.d6d58a85e1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#discussion_r3036243451
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -821,9 +833,7 @@ let
>  
>      let
>        mainProgram = meta.mainProgram or null;
> -      env' = env // {
> -        ${if mainProgram != null then "NIX_MAIN_PROGRAM" else null} = mainProgram;
> -      };
> +      env' = if mainProgram != null then env // { NIX_MAIN_PROGRAM = mainProgram; } else env;

Great.
