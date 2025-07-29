From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: config extend
Date: Tue, 29 Jul 2025 18:47:41 +0000
Message-ID: <428153.rc2240679056@nixpkgs.nixlore.dev>
In-Reply-To: <428153.rc2237395999@nixpkgs.nixlore.dev>
References: <428153@nixpkgs.nixlore.dev> <428153.rc2237395999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428153#discussion_r2240679056
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -58,6 +58,24 @@ let
>        '';
>      });
>  
> +  drupalSettings =
> +    hostName: cfg:

OK, so I've reduced the `drupalSettings` call down to just the most important one, and I've extended the `reloadTriggers` key on the init service to react to the config attributes that would cause `drupalSettings` to be re-evaluated. This should make it so that the new settings always get linked back to the state directory and everything will update.
