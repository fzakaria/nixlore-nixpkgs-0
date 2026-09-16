From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: fix module for rundeck 6.x
Date: Wed, 16 Sep 2026 10:08:57 +0000
Message-ID: <563823.rc4024823884@nixpkgs.nixlore.dev>
In-Reply-To: <563823.patch.b063b8f9b2a6@nixpkgs.nixlore.dev>
References: <563823@nixpkgs.nixlore.dev> <563823.patch.b063b8f9b2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563823#discussion_r4024823884
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -631,7 +673,7 @@ in
>            replaceSecret "@SERVER_UUID@" "${cfg.dataDir}/.uuid" "${cfg.configDir}/framework.properties"
>          )}
>  
> -        if [ -f ${cfg.dataDir}/etc/framework.properties ]; then
> +        if ! cmp -s ${cfg.configDir}/framework.properties ${cfg.dataDir}/etc/framework.properties; then
>            install -m 0640 ${cfg.configDir}/framework.properties ${cfg.dataDir}/etc/framework.properties
>          fi

Do we need to keep this check ?

Would it be a good idea to just override `${cfg.dataDir}/etc/framework.properties` by default ?
