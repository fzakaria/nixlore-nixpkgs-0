From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: use finalAttrs.src for all immich derivations
Date: Tue, 11 Nov 2025 14:59:57 +0000
Message-ID: <460603.rc2514564611@nixpkgs.nixlore.dev>
In-Reply-To: <460603.patch.70b94cbb0b99@nixpkgs.nixlore.dev>
References: <460603@nixpkgs.nixlore.dev> <460603.patch.70b94cbb0b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460603#discussion_r2514564611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -225,7 +232,7 @@ stdenv.mkDerivation {
>      \) -exec rm -r {} +
>  
>      mkdir -p "$packageOut/build"
> -    ln -s '${web}' "$packageOut/build/www"
> +    ln -s '${finalAttrs.finalPackage.web}' "$packageOut/build/www"

```suggestion
    ln -s '${finalAttrs.passthru.web}' "$packageOut/build/www"
```
