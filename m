From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Tue, 20 Oct 2026 00:53:43 +0000
Message-ID: <573013.rc4320388506@nixpkgs.nixlore.dev>
In-Reply-To: <573013.rc4319050772@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.rc4319050772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4320388506
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +          description = "Database user.";
> +        };
> +
> +        password = lib.mkOption {
> +          type = lib.types.nullOr lib.types.str;
> +          default = "affine";
> +          description = "Database password.";
> +        };

> For consistency and user choice, can I use this instead?
> 
> ```
>         password = lib.mkOption {
>           type = lib.types.nullOr secret;
>           example = {
>             _secret = "/var/lib/affine/database.password";
>           };
>           description = "Database password.";
>         };
> ```

the conventional way is with `passwordFile`, you should check other modules to see how they implement it
