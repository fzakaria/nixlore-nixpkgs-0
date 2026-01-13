From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix build/host platform cross-compilation
Date: Tue, 13 Jan 2026 05:36:22 +0000
Message-ID: <479317.rc2684898460@nixpkgs.nixlore.dev>
In-Reply-To: <479317.rc2684884989@nixpkgs.nixlore.dev>
References: <479317@nixpkgs.nixlore.dev> <479317.rc2684884989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479317#discussion_r2684898460
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
> @@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = true;
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

Could you check this:

```
nix-repl> stdenv.buildPlatform.avx2Support
false

nix-repl> stdenv.hostPlatform.avx2Support
true
```
