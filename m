From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: Port to RFC42-style settings
Date: Wed, 02 Sep 2026 18:51:20 +0000
Message-ID: <556683.rc3917547047@nixpkgs.nixlore.dev>
In-Reply-To: <556683.patch.9e122a71ee69@nixpkgs.nixlore.dev>
References: <556683@nixpkgs.nixlore.dev> <556683.patch.9e122a71ee69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556683#discussion_r3917547047
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
> @@ -54,67 +96,75 @@ in
> [...]
> +              '';
> +            };
> +
> +            db_password = mkOption {
> +              type = types.nullOr types.str;
> +              default = null;
> +              description = ''
> +                The database user's password (has no effect if type is "sqlite").

It might be nice to note here that the password can be provided as a hash.

EDIT: I mixed this together with the web auth user/password options, ofc giving the database a hash wouldn't suffice. Feel free to consider it out of scope, but it would be nice if this had some sort of secret handling.
