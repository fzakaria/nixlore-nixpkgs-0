From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init
Date: Sun, 14 Dec 2025 08:04:30 +0000
Message-ID: <426270.rc2616819672@nixpkgs.nixlore.dev>
In-Reply-To: <426270.rc2615565611@nixpkgs.nixlore.dev>
References: <426270@nixpkgs.nixlore.dev> <426270.rc2615565611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426270#discussion_r2616819672
X-GitHub-Login: kashw2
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

Resolved this by using Systemd Credential loading. Thanks for this, didn't know about this in Systemd Services
