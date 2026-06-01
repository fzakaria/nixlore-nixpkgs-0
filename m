From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qhs: fix dependency bounds and tests
Date: Mon, 01 Jun 2026 17:51:12 +0000
Message-ID: <517630.rc3336116008@nixpkgs.nixlore.dev>
In-Reply-To: <517630.patch.6790716eaaff@nixpkgs.nixlore.dev>
References: <517630@nixpkgs.nixlore.dev> <517630.patch.6790716eaaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517630#discussion_r3336116008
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

How does this relate to https://github.com/itchyny/qhs/pull/9 ?

i.e. do we still need this once the merged PR becomes available to us?
