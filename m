From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Thu, 10 Sep 2026 15:26:50 +0000
Message-ID: <552347.rc3980708690@nixpkgs.nixlore.dev>
In-Reply-To: <552347.patch.424cb5bde295@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev> <552347.patch.424cb5bde295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#discussion_r3980708690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -24,6 +28,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    # Build without the self-updating feature
>    buildNoDefaultFeatures = true;
> +  buildFeatures =
> +    lib.optional withSync "sync"
> +    ++ lib.optional withServer "server"
> +    ++ lib.optional withImport "import"
> +    ++ lib.optional withLSP "lsp";

```suggestion
  buildFeatures = [
    "import"
    "lsp"
    "server"
    "sync"
  ];
```
