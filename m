From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Default to plugins enabled
Date: Wed, 20 May 2026 20:54:33 +0000
Message-ID: <522300.rc3277113000@nixpkgs.nixlore.dev>
In-Reply-To: <522300.rc3276893681@nixpkgs.nixlore.dev>
References: <522300@nixpkgs.nixlore.dev> <522300.rc3276893681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522300#discussion_r3277113000
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -90,12 +90,9 @@ in
>  
>              Plugins = {
>                Enabled = mkOption {
> -                default = (builtins.length cfg.plugins) != 0;
> -                defaultText = literalExpression "builtins.length \"\${config.services.navidrome.plugins != 0}\"";

> Also using length != 0 is generally inefficient; it's usually better to do != [] as this avoids walking the entire list to compute its length.

Oh that's great info. The `!= []` would short-circut because there were no things to lazy-evaluate to generate the list vs length would require us rendering the entire array (sorry my describing language isn't great I'm still learning)?
