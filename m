From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clickhouse: Fix service not restarting on config change
Date: Mon, 15 Jun 2026 16:28:28 +0000
Message-ID: <531790.rc3415009117@nixpkgs.nixlore.dev>
In-Reply-To: <531790.patch.7b47649de58d@nixpkgs.nixlore.dev>
References: <531790@nixpkgs.nixlore.dev> <531790.patch.7b47649de58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531790#discussion_r3415009117
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -127,6 +127,14 @@ in
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
>  
> +      # We generate fixed config file paths (names independent from content), so
> +      # we need `restartTriggers` to ensure they are used when their contents change.
> +      restartTriggers =

I think we may use `reloadTriggers` and something like `clickhouse-client -q 'SYSTEM RELOAD CONFIG'` in case of users config change, as it should never require (potentially costly) server restart. 
More conservative approach works too, leaving it up to you.
