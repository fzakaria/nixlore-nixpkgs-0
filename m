From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-modules/generic-builder: move logic to higher scope
Date: Tue, 28 Jul 2026 21:07:17 +0000
Message-ID: <546701.rc3669192301@nixpkgs.nixlore.dev>
In-Reply-To: <546701.rc3669098743@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev> <546701.rc3669098743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701#discussion_r3669192301
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -43,16 +43,28 @@ let
>      ;
>  
>    isCross = stdenv.buildPlatform != stdenv.hostPlatform;
> +  inherit (stdenv.hostPlatform)

I can change it to `hostPlatform.` as a compromise? Halves the attrset lookups instead of removing them entirely.
