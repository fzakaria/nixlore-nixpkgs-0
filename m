From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-modules/generic-builder: move logic to higher scope
Date: Mon, 03 Aug 2026 13:15:39 +0000
Message-ID: <546701.rc3704177793@nixpkgs.nixlore.dev>
In-Reply-To: <546701.rc3669098743@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev> <546701.rc3669098743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701#discussion_r3704177793
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -43,16 +43,28 @@ let
>      ;
>  
>    isCross = stdenv.buildPlatform != stdenv.hostPlatform;
> +  inherit (stdenv.hostPlatform)

I think we already had that at some point and changed it to use `stdenv` everywhere since it would be introduced anyways over time (after all stdenv is in scope and its the normal thing to use). Stuff like that is hard to catch and enforce in reviews.
