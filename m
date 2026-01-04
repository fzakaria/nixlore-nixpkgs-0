From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: fix cross build for windows platforms
Date: Sun, 04 Jan 2026 14:34:06 +0000
Message-ID: <476283.rc2659707874@nixpkgs.nixlore.dev>
In-Reply-To: <476283.patch.93d523cb03f9@nixpkgs.nixlore.dev>
References: <476283@nixpkgs.nixlore.dev> <476283.patch.93d523cb03f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476283#discussion_r2659707874
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
> @@ -58,7 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
>    # https://bugs.astron.com/view.php?id=382
>    doCheck = !stdenv.buildPlatform.isMusl;
>  
> -  makeFlags = lib.optional stdenv.hostPlatform.isWindows "FILE_COMPILE=file";
> +  makeFlags = lib.optional (
> +    !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform
> +  ) "FILE_COMPILE=file${stdenv.buildPlatform.extensions.executable}";

I too think this change should not change the condition of `lib.optional`.
