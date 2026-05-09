From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 18:48:15 +0000
Message-ID: <513858.rc3213722287@nixpkgs.nixlore.dev>
In-Reply-To: <513858.patch.152d862bb082@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.patch.152d862bb082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213722287
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -806,9 +806,7 @@ let
>        );
>  
>      let
> -      env' = env // {
> -        ${if meta ? mainProgram then "NIX_MAIN_PROGRAM" else null} = meta.mainProgram;
> -      };
> +      env' = if meta ? mainProgram then env // { NIX_MAIN_PROGRAM = meta.mainProgram; } else env;

Potential future work: I think this could be inlined into `checkedEnv` with a little finesse, which seems like it might be profitable.
