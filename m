From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/manyfold: init; manyfold: init at 0.153.4
Date: Sun, 06 Dec 2026 13:08:44 +0000
Message-ID: <587670.rc4816890787@nixpkgs.nixlore.dev>
In-Reply-To: <587670.patch.b8c978aaa82c@nixpkgs.nixlore.dev>
References: <587670@nixpkgs.nixlore.dev> <587670.patch.b8c978aaa82c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587670#discussion_r4816890787
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/manyfold.nix b/nixos/modules/services/web-apps/manyfold.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +    users = {
> +      groups.${cfg.group} = { };
> +      users.${cfg.user} = {
> +        inherit (cfg) group;
> +        isSystemUser = true;
> +        extraGroups = lib.optional (
> +          config.services.redis.servers.manyfold.port == 0

why are we checking if the port is 0?
