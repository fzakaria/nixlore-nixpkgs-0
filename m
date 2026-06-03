From: "ink-splatters" <ink-splatters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qhs: fix dependency bounds and tests
Date: Wed, 03 Jun 2026 12:18:00 +0000
Message-ID: <517630.rc3348363893@nixpkgs.nixlore.dev>
In-Reply-To: <517630.rc3336116008@nixpkgs.nixlore.dev>
References: <517630@nixpkgs.nixlore.dev> <517630.rc3336116008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517630#discussion_r3348363893
X-GitHub-Login: ink-splatters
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

`qhs-0.4.3` which includes [itchyny/qhs#9](https://github.com/itchyny/qhs/pull/9) has been released, so I updated to that release and dropped `doJailbreak`.

I also tried dropping the PATH export, but `checkPhase` still fails without that, so it was left intact.
