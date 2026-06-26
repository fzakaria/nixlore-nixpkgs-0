From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Fri, 26 Jun 2026 14:41:14 +0000
Message-ID: <532071.rc3482112172@nixpkgs.nixlore.dev>
In-Reply-To: <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3482112172
X-GitHub-Login: PatrickDaG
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

A friend just told me that `inStore` just removes the `inStore` check and does not actually prevent things from ending up in the store. So I think this should probably still be a string?
