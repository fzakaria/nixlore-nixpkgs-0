From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce, fallout2-ce: add darwin support
Date: Fri, 10 Oct 2025 14:39:23 +0000
Message-ID: <450547.rc2420587505@nixpkgs.nixlore.dev>
In-Reply-To: <450547.patch.7dbf768c9048@nixpkgs.nixlore.dev>
References: <450547@nixpkgs.nixlore.dev> <450547.patch.7dbf768c9048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450547#discussion_r2420587505
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
> @@ -66,22 +69,39 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ SDL2 ];
>  
> +  cmakeFlags = [
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

nit
```suggestion
  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
```
