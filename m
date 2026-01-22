From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 07:59:49 +0000
Message-ID: <470575.rc2715740516@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2702140543@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2702140543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2715740516
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,619 @@
> [...]
> +      if you wish to add your own patch to the module then use the following format to do so.
> +      make sure to remove anything editing the `config.def.h` to ensure that no errors occur
> +      ++ (if <enable-patch> then [ <patch-dir> ] else [])
> +    */
> +    patches =
> +      (oldAttrs.patches or [ ])
> +      ++ cfg.package.patches
> +      ++ (if cfg.patches.gaps.enable then [ ./gaps.diff ] else [ ]);

Things like this are usually done by adding a readonly `finalPackage` option, see e.g. the postgresql module:

https://github.com/NixOS/nixpkgs/blob/3ceaaa8bc963ced4d830e06ea2d0863b6490ff03/nixos/modules/services/databases/postgresql.nix#L131-L151
