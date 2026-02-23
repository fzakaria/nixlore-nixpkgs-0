From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pascube: 1.5.1 -> 1.7.0
Date: Mon, 23 Feb 2026 15:48:40 +0000
Message-ID: <481889.rc2841601057@nixpkgs.nixlore.dev>
In-Reply-To: <481889.patch.f0f242ec4e9f@nixpkgs.nixlore.dev>
References: <481889@nixpkgs.nixlore.dev> <481889.patch.f0f242ec4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481889#discussion_r2841601057
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pascube/package.nix b/pkgs/by-name/pa/pascube/package.nix
> @@ -1,47 +1,46 @@
> [...]
> -  runtimeDependencies = [
> -    libGLU
> +    SDL2
>    ];
>  
>    buildPhase = ''
>      runHook preBuild
> +    clang -c -g -gdwarf-2 -masm=intel -O3 -D linux -fverbose-asm -fno-builtin \

These are related to debug symbols which will be stripped anyway.
```suggestion
    clang -c -O3 -D linux -fverbose-asm -fno-builtin \
```
