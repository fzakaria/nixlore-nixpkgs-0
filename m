From: "mr-kitten25565" <mr-kitten25565@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Wed, 12 Aug 2026 00:29:11 +0000
Message-ID: <549947.rc3762735142@nixpkgs.nixlore.dev>
In-Reply-To: <549947.rc3752121601@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev> <549947.rc3752121601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947#discussion_r3762735142
X-GitHub-Login: mr-kitten25565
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

R41 handels merging the old llama-swap.settings with the newly generated settings.
 (no preexisting options were removed if i have done this correctly)
