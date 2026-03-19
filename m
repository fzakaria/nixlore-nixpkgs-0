From: "ja0nz" <ja0nz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel-agent: add dataDir option
Date: Thu, 19 Mar 2026 14:52:17 +0000
Message-ID: <500866.rc2960610182@nixpkgs.nixlore.dev>
In-Reply-To: <500866.rc2959471983@nixpkgs.nixlore.dev>
References: <500866@nixpkgs.nixlore.dev> <500866.rc2959471983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500866#discussion_r2960610182
X-GitHub-Login: ja0nz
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

`cfg.environment` is a shallow attrset so `cfg.dataDir` will overwrite `cfg.environment.DATA_DIR` in the result.  I believe this is anticipated behaviour. Thanks for your input thou
