From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Mon, 10 Aug 2026 18:08:07 +0000
Message-ID: <549947.rc3752121601@nixpkgs.nixlore.dev>
In-Reply-To: <549947.patch.311f6368b005@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.patch.311f6368b005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3752121601
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -7,7 +7,110 @@
> [...]
> +      cmd = "${lib.getExe' modelCfg.package "llama-server"} ${lib.escapeShellArgs args}";
> +    }
> +    // lib.optionalAttrs (modelCfg.aliases != [ ]) {
> +      inherit (modelCfg) aliases;
> +    }
> +    // lib.optionalAttrs (modelCfg.concurrencyLimit != null) {
> +      inherit (modelCfg) concurrencyLimit;
> +    }

Probably need a mechanism for extra llama-swap settings here.

E.g. if I wanted to change the `description`, `env`, `ttl`, `filters`, `metadata` etc
