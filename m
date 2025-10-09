From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsidp: init at 0.0.4, nixos/tsidp: init module
Date: Thu, 09 Oct 2025 11:31:33 +0000
Message-ID: <446033.rc2416476629@nixpkgs.nixlore.dev>
In-Reply-To: <446033.rc2415548390@nixpkgs.nixlore.dev>
References: <446033@nixpkgs.nixlore.dev> <446033.rc2415548390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446033#discussion_r2416476629
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tsidp.nix b/nixos/modules/services/security/tsidp.nix
> @@ -0,0 +1,245 @@
> [...]
> +              ${optionalString (cfg.settings.localPort != null) "-local-port=${cfg.localPort}"} \
> +              ${optionalString (cfg.settings.useLocalTailscaled) "-use-local-tailscaled"} \
> +              ${optionalString (cfg.settings.enableFunnel) "-funnel"} \
> +              ${optionalString (cfg.settings.enableSts) "-enable-sts"} \
> +              ${optionalString (cfg.settings.logLevel != "info") "-log=${cfg.logLevel}"} \
> +              ${optionalString (cfg.settings.debugAllRequests) "-debug-all-requests"} \
> +              ${optionalString (cfg.settings.debugTsnet) "-debug-tsnet"}
> +          '';

Wow, can't believe I missed that, thanks.
