From: "Vagahbond" <Vagahbond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 23:23:22 +0000
Message-ID: <573013.rc4319883555@nixpkgs.nixlore.dev>
In-Reply-To: <573013.rc4319050772@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.rc4319050772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319883555
X-GitHub-Login: Vagahbond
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

For consistency and user choice, can I use this instead?
```
        password = lib.mkOption {
          type = lib.types.nullOr secret;
          example = {
            _secret = "/var/lib/affine/database.password";
          };
          description = "Database password.";
        };
```
