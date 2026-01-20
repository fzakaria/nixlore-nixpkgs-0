From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/homepage-dashboard: Allow multiple environmentFiles
Date: Tue, 20 Jan 2026 05:56:28 +0000
Message-ID: <471565.rc2706864319@nixpkgs.nixlore.dev>
In-Reply-To: <471565.patch.d57c48cd2c62@nixpkgs.nixlore.dev>
References: <471565@nixpkgs.nixlore.dev> <471565.patch.d57c48cd2c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471565#discussion_r2706864319
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -41,18 +49,18 @@ in
>          '';
>        };
>  
> -      environmentFile = lib.mkOption {
> -        type = lib.types.str;
> +      environmentFiles = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;

I think we should use `lib.types.path` as it seems like that is how other services have gone about this. 

```suggestion
        type = lib.types.listOf lib.types.path;
```
Some examples:

https://github.com/NixOS/nixpkgs/blob/7241bcbb4f099a66aafca120d37c65e8dda32717/nixos/modules/services/web-servers/traefik.nix#L112

https://github.com/NixOS/nixpkgs/blob/7241bcbb4f099a66aafca120d37c65e8dda32717/nixos/modules/services/web-apps/gotify-server.nix#L52

https://github.com/NixOS/nixpkgs/blob/7241bcbb4f099a66aafca120d37c65e8dda32717/nixos/modules/virtualisation/oci-containers.nix#L131
