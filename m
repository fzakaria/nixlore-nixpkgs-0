From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wallos: init at 4.9.5
Date: Wed, 17 Jun 2026 22:16:45 +0000
Message-ID: <531454.rc3431792152@nixpkgs.nixlore.dev>
In-Reply-To: <531454.patch.15e268f250d1@nixpkgs.nixlore.dev>
References: <531454@nixpkgs.nixlore.dev> <531454.patch.15e268f250d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531454#discussion_r3431792152
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wallos.nix b/nixos/modules/services/web-apps/wallos.nix
> @@ -0,0 +1,1015 @@
> [...]
> +      pkgs.coreutils
> +    ];
> +    text = ''
> +      export TZ=${cfg.timezone}
> +      cd ${runtimeDir}
> +
> +      # Create database if it does not exist.
> +      php endpoints/cronjobs/createdatabase.php

This seems fragile, I guess it isn't a huge deal, but I would be concerned about the upstream behavior of this script changing and overwriting things.
