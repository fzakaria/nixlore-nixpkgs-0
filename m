From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 3.9.4 -> 3.10.4
Date: Thu, 18 Dec 2025 00:11:46 +0000
Message-ID: <462771.rc2629027601@nixpkgs.nixlore.dev>
In-Reply-To: <462771.patch.cdfe58996753@nixpkgs.nixlore.dev>
References: <462771@nixpkgs.nixlore.dev> <462771.patch.cdfe58996753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462771#discussion_r2629027601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -130,8 +131,8 @@ buildNpmPackage' rec {
>        exit 1
>      fi
> 
> -    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
> -      --replace-fail "\''${compiler_module_1.compilerModule}/dart-sass/src/dart" "${lib.getExe' dart "dartaotruntime"}"
> +    patchelf --set-interpreter $(< $NIX_CC/nix-support/dynamic-linker) node_modules/sass-embedded-*/dart-sass/src/dart
> +    # patchelf node_modules/sass-embedded-*/dart-sass/src/dart

```suggestion
```
