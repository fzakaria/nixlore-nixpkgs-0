From: "20Finger-Squared" <20Finger-Squared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Sun, 18 Jan 2026 18:14:05 +0000
Message-ID: <470575.rc2702614759@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2702144854@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2702144854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2702614759
X-GitHub-Login: 20Finger-Squared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,619 @@
> [...]
> +      };
> +      launchKey = mkOption {
> +        type = types.str;
> +        default = "XK_p";
> +      };
> +      appCmd = mkOption {
> +        type = types.str;
> +        default = "dmenu_run";

Dmenu requires a flag inside it's args to know which monitor is open. The reason I made it an option is because inside dwm there is a variable that is for dmenu to know which monitor to spawn on.
Also I noticed that other wm included opts like these and I thought it'd be best to make sure that there is a applaucher as an option to make sure the user defines one.
