From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i2pd: fix config check for yggdrasil-only setups
Date: Sat, 22 Aug 2026 17:40:43 +0000
Message-ID: <554625.rc3836619626@nixpkgs.nixlore.dev>
In-Reply-To: <554625.patch.9e8b1e204a9c@nixpkgs.nixlore.dev>
References: <554625@nixpkgs.nixlore.dev> <554625.patch.9e8b1e204a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554625#discussion_r3836619626
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -410,8 +410,13 @@ in
> [...]
> -      i2pdCheckedConfig = gen "placeholder";
> +      i2pdConfig = gen "id" cfg.settings;
> +      # i2pd has no parse-only mode and requires a transport during startup.
> +      i2pdCheckedConfig = gen "placeholder" (
> +        lib.recursiveUpdate cfg.settings {
> +          ntcp2.enabled = true;
> +        }
> +      );

Does this mean that if this is not enabled in the config, then the service will fail on startup, despite the check passing? It seems a bit weird to enable stuff in order to make the check succeed if the stuff we're enabling to do so is the exact type of missing options that we'd want to catch with this check.

Would it be possible to instead enable this by default if no other transports are enabled, or something similar?
