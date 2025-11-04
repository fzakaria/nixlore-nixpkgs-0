From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clickhouse: allow configuring with Nix attribute set
Date: Tue, 04 Nov 2025 20:18:45 +0000
Message-ID: <458319.rc2491937563@nixpkgs.nixlore.dev>
In-Reply-To: <458319.rc2491862147@nixpkgs.nixlore.dev>
References: <458319@nixpkgs.nixlore.dev> <458319.rc2491862147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458319#discussion_r2491937563
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -40,19 +125,28 @@ in
> [...]
>        serviceConfig = {
>          Type = "notify";
> +
>          User = "clickhouse";
>          Group = "clickhouse";
> +
> +        StateDirectory = "clickhouse";
> +        RuntimeDirectory = "clickhouse";

Let me revert service unit changes; I'd better solve it separately, together with https://github.com/ClickHouse/ClickHouse/issues/86072.
