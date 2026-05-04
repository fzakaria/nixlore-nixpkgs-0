From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: 0.2026.04.15.08.45.stable_04 -> 0.2026.06.03.09.49.stable_01
Date: Mon, 04 May 2026 19:24:15 +0000
Message-ID: <515772.c4373859041@nixpkgs.nixlore.dev>
In-Reply-To: <515772@nixpkgs.nixlore.dev>
References: <515772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515772#issuecomment-4373859041
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fixed it locally with:
> 
> ```diff
> diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
> index 04fa9935db..d2771e6d29 100644
> --- a/pkgs/by-name/wa/warp-terminal/package.nix
> +++ b/pkgs/by-name/wa/warp-terminal/package.nix
> @@ -4,7 +4,7 @@
>    stdenv,
>    fetchurl,
>    autoPatchelfHook,
> -  undmg,
> +  _7zz,
>    zstd,
>    alsa-lib,
>    curl,
> @@ -107,7 +107,8 @@
>  
>      sourceRoot = ".";
>  
> -    nativeBuildInputs = [ undmg ];
> +    # Warp.dmg is APFS formatted, which is unsupported by undmg
> +    nativeBuildInputs = [ _7zz ];
>  
>      installPhase = ''
>        runHook preInstall
> ```

Please open a new PR with these changes replacing this one.
