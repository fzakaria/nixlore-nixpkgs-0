From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Wed, 15 Jul 2026 08:21:45 +0000
Message-ID: <532071.rc3585622458@nixpkgs.nixlore.dev>
In-Reply-To: <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3585622458
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -61,6 +68,26 @@ in
>          '';
>        };
>      };
> +    secrets = mkOption {
> +      type = types.attrsOf types.externalPath;
> +      default = {
> +        HBOX_AUTH_API_KEY_PEPPER = "/var/lib/homebox/api-pepper-secret";

Maybe I am missing something here, but do we really want this in `default`? The moment we define any other secret ourselves this will be lost which then propagates to `pepperDefault` - at that point it won't be created even though the news enty says so. 

Why not default this like the other ones?
