From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 20:22:15 +0000
Message-ID: <513729.rc3144104072@nixpkgs.nixlore.dev>
In-Reply-To: <513729.rc3144065815@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.rc3144065815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144104072
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -823,9 +823,8 @@ let
>        );
>  
>      let
> -      mainProgram = meta.mainProgram or null;
>        env' = env // {
> -        ${if mainProgram != null then "NIX_MAIN_PROGRAM" else null} = mainProgram;
> +        ${if meta ? mainProgram then "NIX_MAIN_PROGRAM" else null} = meta.mainProgram;
>        };

`mainProgram = null` returns no results in nixpkgs, so I think it's worth the performance improvement. I have a patch if you disagree, though.
