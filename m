From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Wed, 18 Mar 2026 11:36:52 +0000
Message-ID: <470416.rc2952785405@nixpkgs.nixlore.dev>
In-Reply-To: <470416.patch.c70e3c440239@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.patch.c70e3c440239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2952785405
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/goupile.nix b/nixos/modules/services/web-apps/goupile.nix
> @@ -0,0 +1,172 @@
> [...]
> +            }
> +          ];
> +        };
> +      }
> +      {
> +        services.goupile.configFile = lib.mkOptionDefault (
> +          settingsFormat.generate "goupile.ini" cfg.settings
> +        );

Not sure, but if you use default priority (i.e. without using lib.mk*Default), then the user may get a better warning if they choose to set configFile directly.

Not blocking, the current implementation is certainly fine.
