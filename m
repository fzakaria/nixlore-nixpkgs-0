From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Wed, 17 Dec 2025 17:31:04 +0000
Message-ID: <442904.rc2627945746@nixpkgs.nixlore.dev>
In-Reply-To: <442904.rc2558079655@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.rc2558079655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2627945746
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,215 @@
> [...]
> +      "d /var/lib/portmaster/runtime 0755 root root -"
> +      "d /usr/lib/portmaster 0755 root root -"
> +      "L+ /var/lib/portmaster/runtime/portmaster-core - - - - ${cfg.package}/usr/lib/portmaster/portmaster-core"
> +      "L+ /var/lib/portmaster/runtime/portmaster - - - - ${cfg.package}/usr/lib/portmaster/portmaster"
> +      "L+ /var/lib/portmaster/runtime/portmaster.zip - - - - ${cfg.package}/usr/lib/portmaster/portmaster.zip"
> +      "L+ /var/lib/portmaster/runtime/assets.zip - - - - ${cfg.package}/usr/lib/portmaster/assets.zip"
> +      # Portmaster hardcoded expectation - portmaster.zip needs to be accessible from /usr/lib/portmaster/
> +      "L+ /usr/lib/portmaster/portmaster.zip - - - - ${cfg.package}/usr/lib/portmaster/portmaster.zip"

Haven't been able to get this to work. I honestly also don't know why it doesn't work (or a simple symlink for that matter) but something in the source code must be a bit weird or I'm doing something wrong
