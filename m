From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i2pd: fix config check for yggdrasil-only setups
Date: Sun, 23 Aug 2026 17:08:53 +0000
Message-ID: <554625.rc3839089230@nixpkgs.nixlore.dev>
In-Reply-To: <554625.rc3836619626@nixpkgs.nixlore.dev>
References: <554625@nixpkgs.nixlore.dev> <554625.rc3836619626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554625#discussion_r3839089230
X-GitHub-Login: jaredmontoya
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

I added a `lib.optionalAttrs` condition.
I'm not sure but `lib.mkIf`on ntcp.enabled probably would work just as well.
