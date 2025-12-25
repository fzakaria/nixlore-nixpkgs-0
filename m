From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Thu, 25 Dec 2025 11:12:13 +0000
Message-ID: <473065.rc2646874991@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2646862735@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2646862735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2646874991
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
> +    cmakeCommonFlags="''${cmakeFlags[@]}"

That is also deprecated as of the current implementation because `''\$` is just `$` (which is useless in most cases and while technically useful in this case still redundant as of the existing `''${` escape for `${`)

```
nix-repl> ''_''\${ ''
warning: ''\$ is an ill-defined escape. You can drop the ''\ and simply write $ instead. Use --extra-deprecated-features broken-string-escape to silence this warning.
         at «string»:1:7:
              1| ''_''\${ ''
               |       ^
"_\${ "

nix-repl> ''_''${ ''  
"_\${ "
```

though maybe we should adjust the deprecation, I'll take it for discussion
