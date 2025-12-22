From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Mon, 22 Dec 2025 09:04:45 +0000
Message-ID: <473065.rc2639161219@nixpkgs.nixlore.dev>
In-Reply-To: <473065.patch.127761a03265@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.patch.127761a03265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2639161219
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
> @@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> -    cmakeCommonFlags="$''\{cmakeFlags[@]}"
> +    cmakeCommonFlags="''\${cmakeFlags[@]}"

shortens even further to

```suggestion
    cmakeCommonFlags="''${cmakeFlags[@]}"
```
