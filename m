From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Wed, 17 Sep 2025 06:58:23 +0000
Message-ID: <442904.rc2354507931@nixpkgs.nixlore.dev>
In-Reply-To: <442904.rc2352859478@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.rc2352859478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2354507931
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,194 @@
> [...]
> +      "d /var/lib/portmaster/databases/icons 0755 root root -"
> +      "d /var/lib/portmaster/config 0755 root root -"
> +      "d /var/lib/portmaster/intel 0755 root root -"
> +      "d /usr/lib/portmaster 0755 root root -"
> +      "L+ /usr/lib/portmaster/portmaster-core - - - - ${cfg.package}/usr/lib/portmaster/portmaster-core"
> +      "L+ /usr/lib/portmaster/portmaster - - - - ${cfg.package}/usr/lib/portmaster/portmaster"
> +      "L+ /usr/lib/portmaster/portmaster.zip - - - - ${cfg.package}/usr/lib/portmaster/portmaster.zip"
> +      "L+ /usr/lib/portmaster/assets.zip - - - - ${cfg.package}/usr/lib/portmaster/assets.zip"

The problem here is that portmaster has this path hardcoded and sadly won't run without that. Do I understand you right that the package won't get included if it writes to `/usr`? Because in that case I'll contact the dev and wait until this is resolved. Thanks a lot for your time! :)
