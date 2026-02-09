From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Gifcurry: 3.0.0.1 -> 6.0.1.0, unbroken
Date: Mon, 09 Feb 2026 05:11:03 +0000
Message-ID: <488237.rc2780629671@nixpkgs.nixlore.dev>
In-Reply-To: <488237.patch.5873fb22aafa@nixpkgs.nixlore.dev>
References: <488237@nixpkgs.nixlore.dev> <488237.patch.5873fb22aafa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488237#discussion_r2780629671
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/gifcurry/default.nix b/pkgs/development/haskell-modules/gifcurry/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    ];
> +  };
> +
> +  gstPluginsGood = gst_all_1.gst-plugins-good.override {
> +    gtkSupport = true;
> +  };
> +
> +  base = haskellPackages.callCabal2nix "gifcurry" src { };

> I can build it locally but github actions failed
> ```
> nix build .#haskellPackages.Gifcurry
> ```

This is because `callCabal2nix` is IFD.  Nixpkgs does not allow IFD and builds pkgs with `--option allow-import-from-derivation false`.

FYI, you can change `src`, add patches and (almost?) anything via `overrideCabal` or its thin-wrappers.  No need to use `overrideCabal`, I guess.
