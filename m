From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix build/host platform cross-compilation
Date: Tue, 13 Jan 2026 12:18:06 +0000
Message-ID: <479317.rc2686168794@nixpkgs.nixlore.dev>
In-Reply-To: <479317.rc2684884989@nixpkgs.nixlore.dev>
References: <479317@nixpkgs.nixlore.dev> <479317.rc2684884989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479317#discussion_r2686168794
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

```
nix-repl> p = import ./. { localSystem = { system = "x86_64-linux"; gcc.arch = "x86-64"; }; crossSystem = { system = "x86_64-linux"; gcc.arch = "x86-64-v3"; }; }

nix-repl> p.libxcrypt.doCheck
false
```

This is on master and without applying your patch.
