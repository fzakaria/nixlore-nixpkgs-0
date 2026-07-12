From: "caass" <caass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Sun, 12 Jul 2026 15:28:22 +0000
Message-ID: <540913.rc3566580703@nixpkgs.nixlore.dev>
In-Reply-To: <540913.rc3566230617@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev> <540913.rc3566230617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#discussion_r3566580703
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -400,12 +400,18 @@ builtins.intersectAttrs super {
> [...]
> +      overrideCabal (drv: {
> +        postInstall = ''
> +          ${drv.postInstall or ""}
> +          ln -s "''${!outputBin}/bin/pandoc" "''${!outputBin}/bin/pandoc-server"
> +        '';
> +      }) super.pandoc-cli
> +    )
> +  );

Oh cool, I didn't realize you could do this!
