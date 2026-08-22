From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i2pd: fix config check for yggdrasil-only setups
Date: Sat, 22 Aug 2026 18:55:08 +0000
Message-ID: <554625.rc3836767862@nixpkgs.nixlore.dev>
In-Reply-To: <554625.rc3836619626@nixpkgs.nixlore.dev>
References: <554625@nixpkgs.nixlore.dev> <554625.rc3836619626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554625#discussion_r3836767862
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

The catch is that the check environment does not match the actual target execution environment.
The check does not have access to yggdrasil so it will fail if all transports except yggdrasil are disabled.
An actual user like me will have the yggdrasil service enabled and available for i2pd to work, but will never get through the check using a yggdrasil-only config.

An alternative solution to this would be to try and make the check environment more like the target environment, which means making the yggdrasil service a part of the check envronment. But this would be even more complicated than the current check and would involve at least one more package.

A yggdrasil only config may be useful because there are i2p nodes that have both internet peerings and yggdrasil enabled, they act as a bridge between the yggdrasil i2p network and the internet i2p network. That means someone who enables yggdrasil only can still reach i2p nodes that don't use yggdrasil and yggdrasil can effectively be used as a way to obfuscate usage of i2p by masking it as yggdrasil activity and yggdrasil activity can look like any of the peer protocols it supports.
