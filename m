From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel-agent: add dataDir option
Date: Thu, 19 Mar 2026 13:19:27 +0000
Message-ID: <500866.rc2960004164@nixpkgs.nixlore.dev>
In-Reply-To: <500866.rc2959471983@nixpkgs.nixlore.dev>
References: <500866@nixpkgs.nixlore.dev> <500866.rc2959471983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500866#discussion_r2960004164
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -126,7 +131,7 @@ in
>  
>        environment = lib.mapAttrs (
>          _: value: if lib.isBool value then (lib.boolToString value) else value
> -      ) cfg.environment;
> +      ) (cfg.environment // { DATA_DIR = cfg.dataDir; });

If the user defines both `dataDir` and `environment.DATA_DIR` you would have duplicate keys in the attrset. I have had some problems in the past in such cases, so I am a bit (over)cautious probably.

`recursiveUpdate` solved such problems so thats why I recommended it here. But if you are really sure it will work without it, then you can ignore the proposed change.
