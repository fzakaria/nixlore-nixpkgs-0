From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocket-id: 1.6.4 -> 1.7.0
Date: Tue, 12 Aug 2025 12:36:34 +0000
Message-ID: <432938.rc2269701972@nixpkgs.nixlore.dev>
In-Reply-To: <432938.patch.da3f8098eeb9@nixpkgs.nixlore.dev>
References: <432938@nixpkgs.nixlore.dev> <432938.patch.da3f8098eeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432938#discussion_r2269701972
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -36,22 +38,28 @@ buildGoModule (finalAttrs: {
> [...]
> +    };
>  
>      env.BUILD_OUTPUT_PATH = "dist";
>  
>      installPhase = ''
>        runHook preInstall
>  
> +      pnpm --filter pocket-id-frontend build

Nit: building the frontend should go into its own phase
```suggestion
    buildPhase = ''
      runHook preBuild

      pnpm --filter pocket-id-frontend build

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

```
