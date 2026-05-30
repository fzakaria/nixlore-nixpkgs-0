From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minizip-ng{-compat}: split compat, fixup cmake options, 4.1.0 -> 4.2.1, strictDeps, add kuflierl as maintainer
Date: Sat, 30 May 2026 17:49:16 +0000
Message-ID: <506086.rc3329091056@nixpkgs.nixlore.dev>
In-Reply-To: <506086.patch.edcd4f4efbd6@nixpkgs.nixlore.dev>
References: <506086@nixpkgs.nixlore.dev> <506086.patch.edcd4f4efbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506086#discussion_r3329091056
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
> @@ -10,71 +10,64 @@
>    xz,
>    zstd,
>    openssl,
> +  enableCompat ? false,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "minizip-ng";

> should i add this?
> 
> ```diff
> diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
> index b400ae1a3fb2..c0c1ac2fd6bd 100644
> --- a/pkgs/by-name/mi/minizip-ng/package.nix
> +++ b/pkgs/by-name/mi/minizip-ng/package.nix
> @@ -14,7 +14,7 @@
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = "minizip-ng";
> +  pname = "minizip-ng" + lib.optionalString enableCompat "-compat";
>    version = "4.1.0";
>  
>    src = fetchFromGitHub {
> ```

Personally, I'd say yes.
