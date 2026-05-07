From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 16:19:25 +0000
Message-ID: <514876.rc3202990425@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.1dba638e858f@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.1dba638e858f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3202990425
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  buildFlags = [
> +    "all"
> +    "library"
> +    "MODE=shared"

```suggestion
  makeFlags = [
    "MODE=shared"
    "PREFIX=${placeholder "out"}"
  ];
  
  buildFlags = [
    "all"
    "library"
```

Use `makeFlags` for flags to use both during `buildPhase` and `installPhase`.
