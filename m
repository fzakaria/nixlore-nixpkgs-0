From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce, fallout2-ce: add darwin support
Date: Fri, 10 Oct 2025 04:43:31 +0000
Message-ID: <450547.rc2418484435@nixpkgs.nixlore.dev>
In-Reply-To: <450547.patch.61d87e1a3e5e@nixpkgs.nixlore.dev>
References: <450547@nixpkgs.nixlore.dev> <450547.patch.61d87e1a3e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450547#discussion_r2418484435
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout2-ce/package.nix b/pkgs/by-name/fa/fallout2-ce/package.nix
> @@ -70,22 +73,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      install -D ${launcher} $out/bin/fallout2-ce
>      substituteInPlace $out/bin/fallout2-ce --subst-var out
> +  '';
>  
> -    runHook postInstall
> +  postInstallDarwin = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/Applications/Fallout2-CE
> +    cp -r "Fallout II Community Edition.app" "$out/Applications/Fallout2-CE/Fallout II Community Edition.app"

```suggestion
    cp -r "Fallout 2 Community Edition.app" "$out/Applications/Fallout2-CE/Fallout II Community Edition.app"
```

Preserving naming convention from [here](https://github.com/alexbatalov/fallout2-ce)
