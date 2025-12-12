From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init
Date: Fri, 12 Dec 2025 20:58:57 +0000
Message-ID: <426270.rc2615565611@nixpkgs.nixlore.dev>
In-Reply-To: <426270.patch.a61a6552e279@nixpkgs.nixlore.dev>
References: <426270@nixpkgs.nixlore.dev> <426270.patch.a61a6552e279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426270#discussion_r2615565611
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,96 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {
> +        POSTGRES_USER = cfg.postgresUser;
> +        POSTGRES_PASSWORD = cfg.postgresPassword;
> +        POSTGRES_IP = cfg.postgresAddress;
> +        POSTGRES_PORT = toString cfg.postgresPort;
> +        POSTGRES_DB = cfg.postgresDatabase;
> +        JWT_SECRET = cfg.jwtSecret;

Passing a jwt secret like this is not acceptable because it will be globally readable in the Nix store. Please try to come up with an alternative, e.g. providing the key as a systemd credential that is read and exposed as an environment variable by a wrapper script.
