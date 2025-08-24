From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/temporal: init module
Date: Sun, 24 Aug 2025 14:47:35 +0000
Message-ID: <436466.rc2296690456@nixpkgs.nixlore.dev>
In-Reply-To: <436466.rc2296675117@nixpkgs.nixlore.dev>
References: <436466@nixpkgs.nixlore.dev> <436466.rc2296675117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436466#discussion_r2296690456
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/temporal/default.nix b/nixos/modules/services/cluster/temporal/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +        ExecStart = ''
> +          ${cfg.package}/bin/temporal-server --root / --config /etc/temporal/ -e temporal-server start \
> +          ${lib.escapeShellArgs cfg.extraFlags}
> +        '';
> +        User = cfg.user;
> +        Group = cfg.group;
> +        Restart = "on-failure";
> +        DynamicUser = usingDefaultUserAndGroup && usingDefaultDataDir;

I think this is fine as Temporal itself should be self-contained (and really people should be backing it with an external DB): https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md
