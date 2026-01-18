From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Sun, 18 Jan 2026 05:46:20 +0000
Message-ID: <470575.rc2702140543@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3675238873@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3675238873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702140543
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

Never seen something like this in a module (and a [quick search](https://search.nixos.org/options?channel=25.11&query=patches+%7C%7C+src) doesn't bring up anything), I'm not sure this should be included.

A `package = lib.mkPackageOption ...` option that would then be overridden with the `postPatch` would probably be much better (and much more maintainable, just the gaps patch is pretty big and could break with updates).
