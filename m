From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rizu: init at 0-unstable-2026-11-02
Date: Sat, 21 Mar 2026 22:14:18 +0000
Message-ID: <501068.rc2970391728@nixpkgs.nixlore.dev>
In-Reply-To: <501068.patch.3d8dd0a6cdc2@nixpkgs.nixlore.dev>
References: <501068@nixpkgs.nixlore.dev> <501068.patch.3d8dd0a6cdc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501068#discussion_r2970391728
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rizu/package.nix b/pkgs/by-name/ri/rizu/package.nix
> @@ -0,0 +1,346 @@
> [...]
> +
> +        runHook postBuild
> +      '';
> +
> +      installPhase = ''
> +        runHook preInstall
> +
> +        lib=luamidi.${if stdenv.hostPlatform.isDarwin then "dylib" else "so"}

there is something like `stdenv.hostPlatform.extensions.sharedLibrary` that already exists
