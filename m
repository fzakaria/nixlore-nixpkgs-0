From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add environmentFile option for secrets
Date: Tue, 16 Dec 2025 22:42:10 +0000
Message-ID: <464654.rc2624990358@nixpkgs.nixlore.dev>
In-Reply-To: <464654.patch.b44c2a5758c3@nixpkgs.nixlore.dev>
References: <464654@nixpkgs.nixlore.dev> <464654.patch.b44c2a5758c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464654#discussion_r2624990358
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -68,6 +68,12 @@ in
>            '';
>          };
>        };
> +
> +      environmentFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;
> +        default = null;
> +        description = "Environment file, used to set any secret ATUIN_* environment variables, such as ATUIN_DB_URI containing a password.";

Should we add a link to [Atuin documentation](https://docs.atuin.sh/cli/self-hosting/server-setup/#configuration) to make it easier for users to find which other options are supported?
