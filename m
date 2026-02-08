From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/chrony: add makestep and dispatcherScript option, use pool option for pool server
Date: Sun, 08 Feb 2026 01:50:31 +0000
Message-ID: <482959.rc2778371462@nixpkgs.nixlore.dev>
In-Reply-To: <482959.patch.a40f80e47fa7@nixpkgs.nixlore.dev>
References: <482959@nixpkgs.nixlore.dev> <482959.patch.a40f80e47fa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482959#discussion_r2778371462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -317,5 +384,7 @@ in
>          '';
>        }
>      ];
> +
> +    warnings = lib.optional cfg.initstepslew.enabled "`services.chrony.initstepslew` is deprecated. Consider using `services.chrony.makestep` instead.";

We usually write warnings at the top of config right below assertions. Also I am wondering why we do not remove the option outright and force everyone to migrate to makestep.
Also I am not a fan of triggering this warning all the time with not way to avoid it if inistepslew is still desired.
