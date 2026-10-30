From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clickhouse: reload on configuration change
Date: Fri, 30 Oct 2026 22:19:07 +0000
Message-ID: <580299.rc4428965082@nixpkgs.nixlore.dev>
In-Reply-To: <580299.patch.f5ebbee429e8@nixpkgs.nixlore.dev>
References: <580299@nixpkgs.nixlore.dev> <580299.patch.f5ebbee429e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580299#discussion_r4428965082
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -137,6 +137,15 @@ in
> [...]
> +      # the server watches modification times, which store paths never change
> +      reloadTriggers = [
> +        serverConfigFile
> +        usersConfigFile
> +        cfg.extraServerConfig
> +        cfg.extraUsersConfig
> +      ];
> +      reload = "${cfg.package}/bin/clickhouse-client --query 'SYSTEM RELOAD CONFIG'";

Server may not be configured to listen the default port, or may have a password for `default` user.
