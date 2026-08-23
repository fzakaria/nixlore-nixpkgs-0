From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i2pd: fix config check for yggdrasil-only setups
Date: Sun, 23 Aug 2026 17:22:25 +0000
Message-ID: <554625.rc3839117250@nixpkgs.nixlore.dev>
In-Reply-To: <554625.rc3836619626@nixpkgs.nixlore.dev>
References: <554625@nixpkgs.nixlore.dev> <554625.rc3836619626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554625#discussion_r3839117250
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

I suspect it might not. [`lib.mkIf` just wraps the value in an attrset that gets recognized by the module system before the thunk inside gets evaluated](https://github.com/NixOS/nixpkgs/blob/6e90d09d59dde7442b03cde4a2682b415f78848c/lib/modules.nix#L1545-L1548), but in this case we are not going through the module system so it will probably not work as expected.

The current code addresses the issue though, thanks :)
