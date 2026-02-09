From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: move env variable(s) into env for structuredAttrs (S-T)
Date: Mon, 09 Feb 2026 16:40:12 +0000
Message-ID: <488549.rc2783553528@nixpkgs.nixlore.dev>
In-Reply-To: <488549.patch.0cd404e77a95@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev> <488549.patch.0cd404e77a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549#discussion_r2783553528
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
> @@ -89,9 +89,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  SEARCH_LIB = lib.optionalString (
> -    !stdenv.hostPlatform.isDarwin
> -  ) "${libGLU.out}/lib ${libGL.out}/lib ";
> +  env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
> +    SEARCH_LIB = toString [
> +      "${libGLU.out}/lib"
> +      "${libGL.out}/lib "

Nit:

```suggestion
      "${libGL.out}/lib"
```

It would create a rebuild though.
