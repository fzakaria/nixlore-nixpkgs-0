From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visusort: init at 0-unstable-2025-09-02
Date: Fri, 15 Aug 2025 11:44:38 +0000
Message-ID: <433963.rc2278851701@nixpkgs.nixlore.dev>
In-Reply-To: <433963.patch.3892df8d68bc@nixpkgs.nixlore.dev>
References: <433963@nixpkgs.nixlore.dev> <433963.patch.3892df8d68bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433963#discussion_r2278851701
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visusort/package.nix b/pkgs/by-name/vi/visusort/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    substituteInPlace visusort.py \
> +      --replace-fail './main' '${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}-cli'
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    g++ -O3 -s $(find . -name "*.cpp") -o main

```suggestion
    $CXX -O3 -s $(find . -name "*.cpp") -o main
```
