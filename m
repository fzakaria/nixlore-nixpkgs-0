From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: Port to RFC42-style settings
Date: Thu, 03 Sep 2026 00:04:11 +0000
Message-ID: <556683.rc3919817882@nixpkgs.nixlore.dev>
In-Reply-To: <556683.rc3917547047@nixpkgs.nixlore.dev>
References: <556683@nixpkgs.nixlore.dev> <556683.rc3917547047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556683#discussion_r3919817882
X-GitHub-Login: jtojnar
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

Generally, I would recommend using [peer authentication](https://www.postgresql.org/docs/18/auth-peer.html). Though that is not an option outside unix-domain socket. But doing that properly without horrible hacks will require selfoss changes: https://github.com/fossar/selfoss/pull/1624
