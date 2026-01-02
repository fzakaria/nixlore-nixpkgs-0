From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 02 Jan 2026 08:35:47 +0000
Message-ID: <475423.rc2657066568@nixpkgs.nixlore.dev>
In-Reply-To: <475423.rc2655471382@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.rc2655471382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2657066568
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -174,6 +208,80 @@ in
>            '';
>          };
>  
> +        storage = {
> +          local = lib.mkOption {
> +            type = lib.types.str;

`lib.types.path` will import whatever is referenced to the store which is obviously wrong. I can probably make use of `lib.types. externalPath` but I have not used it before and not sure if it could cause the path to go to the store given the warning [here](https://nixos.org/manual/nixos/stable/#sec-option-types-basic).
