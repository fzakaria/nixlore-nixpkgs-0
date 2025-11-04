From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clickhouse: allow configuring with Nix attribute set
Date: Tue, 04 Nov 2025 20:23:44 +0000
Message-ID: <458319.rc2491949343@nixpkgs.nixlore.dev>
In-Reply-To: <458319.rc2491866200@nixpkgs.nixlore.dev>
References: <458319@nixpkgs.nixlore.dev> <458319.rc2491866200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458319#discussion_r2491949343
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -40,19 +125,28 @@ in
> [...]
> +
>          User = "clickhouse";
>          Group = "clickhouse";
> +
> +        StateDirectory = "clickhouse";
> +        RuntimeDirectory = "clickhouse";
> +        LogsDirectory = "clickhouse-server";
>          ConfigurationDirectory = "clickhouse-server";

The files under `/etc/clickhouse-server` are symlinks to `/nix/store` which is world readable, pretty sure this is useless.
