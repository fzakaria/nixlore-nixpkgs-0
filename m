From: "20Finger-Squared" <20Finger-Squared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 10:11:58 +0000
Message-ID: <470575.rc2716214482@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2715729946@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2715729946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2716214482
X-GitHub-Login: 20Finger-Squared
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

While I was creating this module i had the issue where it wouldn't use the config.h config but i'll see if it's user error
