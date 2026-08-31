From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: cleanup and properly fix vscodium
Date: Mon, 31 Aug 2026 19:23:03 +0000
Message-ID: <549004.rc3897636191@nixpkgs.nixlore.dev>
In-Reply-To: <549004.patch.f4f1ad169299@nixpkgs.nixlore.dev>
References: <549004@nixpkgs.nixlore.dev> <549004.patch.f4f1ad169299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549004#discussion_r3897636191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -250,9 +268,7 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail 'ISABELLE_APPLE_PLATFORM64=arm64-darwin' ""
>    ''
>    + lib.optionalString stdenv.hostPlatform.isLinux ''
> -    arch=${
> -      if stdenv.hostPlatform.system == "aarch64-linux" then "arm64-linux" else stdenv.hostPlatform.system
> -    }
> +    arch=${platform}

```suggestion
```

And please replace the arch bash variable with the nix platform variable
