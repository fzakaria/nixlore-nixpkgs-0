From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 07:56:16 +0000
Message-ID: <470575.rc2715729946@nixpkgs.nixlore.dev>
In-Reply-To: <470575.r3690932967@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.r3690932967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2715729946
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,628 @@
> [...]
> +      make sure to remove anything editing the `config.def.h` to ensure that no errors occur
> +      ++ (lib.optionals [ <patch-dir> ])
> +    */
> +    patches =
> +      (oldAttrs.patches or [ ])
> +      ++ cfg.package.patches
> +      ++ (lib.optionals (cfg.patches.gaps.enable) [ ./gaps.diff ]);
> +    postPatch = "cp ${file} config.h; cp ${file} config.def.h";

```suggestion
    postPatch = "cp ${file} config.h";
```
In addition to the thing from the first review pass, isn't `config.def.h` just a fallback for if `config.h` doesn't exist?
