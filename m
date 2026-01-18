From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: use config.nix.package
Date: Sun, 18 Jan 2026 00:10:34 +0000
Message-ID: <481114.rc2701880574@nixpkgs.nixlore.dev>
In-Reply-To: <481114.patch.644b2e55f7ae@nixpkgs.nixlore.dev>
References: <481114@nixpkgs.nixlore.dev> <481114.patch.644b2e55f7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481114#discussion_r2701880574
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -148,7 +150,7 @@ let
>          ''
>            export NIX_STORE_DIR=$TMPDIR/store
>            export NIX_STATE_DIR=$TMPDIR/state
> -          ${pkgs.buildPackages.nix}/bin/nix-instantiate \
> +          nix-instantiate \

```suggestion
          ${lib.getExe' config.nix.package "nix-instantiate"} \
```
Haven't tested it, but wouldn't this work instead? It'd avoid any potential issues with `nativeBuildInputs`, at least.
