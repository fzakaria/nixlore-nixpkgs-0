From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Thu, 02 Jul 2026 19:02:51 +0000
Message-ID: <532071.rc3515501991@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3482112172@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3482112172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3515501991
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -33,7 +41,22 @@ in
> [...]
>      };
>      settings = mkOption {
> -      type = types.submodule { freeformType = types.attrsOf (types.nullOr types.str); };
> +      type = types.submodule {
> +        freeformType = types.attrsOf (types.nullOr types.str);
> +        options = {
> +          HBOX_AUTH_API_KEY_PEPPER_FILE = mkOption {
> +            type = lib.types.pathWith { inStore = false; };

I think maybe that's not correct as the [`lib.types.externalPath`](https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix#L652-L655) uses `inStore = false` or maybe `inStore` is only valid combined with `absolutePath`
