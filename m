From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Fri, 30 Oct 2026 09:44:46 +0000
Message-ID: <573943.rc4422333278@nixpkgs.nixlore.dev>
In-Reply-To: <573943.rc4274521902@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev> <573943.rc4274521902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#discussion_r4422333278
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -15,10 +15,17 @@ let
> [...]
> -    serviceDirectories = cfg.packages;
> +    serviceDirectories = map (x: x.pkg) (genericClosure {
> +      startSet = map (pkg: {
> +        key = "${pkg}";
> +        inherit pkg;
> +      }) cfg.packages;
> +      operator = _: [ ];
> +    });

I reworked this and we now just use one `buildEnv` to do all the deduplication.
