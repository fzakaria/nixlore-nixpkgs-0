From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qhs: fix dependency bounds and tests
Date: Wed, 03 Jun 2026 18:33:19 +0000
Message-ID: <517630.rc3350965454@nixpkgs.nixlore.dev>
In-Reply-To: <517630.rc3336116008@nixpkgs.nixlore.dev>
References: <517630@nixpkgs.nixlore.dev> <517630.rc3336116008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517630#discussion_r3350965454
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -70,6 +70,14 @@ builtins.intersectAttrs super {
> [...]
> +  qhs = overrideCabal (drv: {
> +    # tests depend on executable
> +    preCheck = ''
> +      ${drv.preCheck or ""}
> +      export PATH="$PWD/dist/build/qhs:$PATH"
> +    '';
> +  }) super.qhs;
> +

If we still need that, even with the fix, then it seems like this is nix-specific - in which case having it in configuration-nix, as you did previously, was correct.
