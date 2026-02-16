From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultimate-doom-builder: init at 0-unstable-2026-02-01
Date: Mon, 16 Feb 2026 23:37:17 +0000
Message-ID: <487610.rc2814378283@nixpkgs.nixlore.dev>
In-Reply-To: <487610.patch.0febcd881786@nixpkgs.nixlore.dev>
References: <487610@nixpkgs.nixlore.dev> <487610.patch.0febcd881786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487610#discussion_r2814378283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    runHook preBuild
> +
> +    # Won't compile without windows codepage identifier for UTF-8
> +
> +    msbuild /nologo /verbosity:minimal -p:Configuration=Release /p:codepage=65001 ./BuilderMono.sln
> +    cp builder.sh Build/builder
> +    chmod +x Build/builder
> +    g++ -std=c++14 -O2 --shared -g3 -o Build/libBuilderNative.so -fPIC -I Source/Native Source/Native/*.cpp Source/Native/OpenGL/*.cpp Source/Native/OpenGL/gl_load/*.c -lX11 -ldl

We want to use $cc otherwise this won't work on clang targets. Also we want to use the compiler wrapper which might set some of those flags already.
