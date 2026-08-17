From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Mon, 17 Aug 2026 16:28:16 +0000
Message-ID: <551448.rc3797205803@nixpkgs.nixlore.dev>
In-Reply-To: <551448.patch.0e283f6d067b@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.patch.0e283f6d067b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3797205803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flame.nix b/nixos/modules/services/web-apps/flame.nix
> @@ -0,0 +1,577 @@
> [...]
> +        # startup's re-copy stays writable too.
> +        cp ${cfg.package}/lib/flame/utils/init/initialConfig.json \
> +           /var/lib/flame/app/utils/init/initialConfig.json
> +        chmod u+w /var/lib/flame/app/utils/init/initialConfig.json
> +
> +        mkdir -p /var/lib/flame/app/data /var/lib/flame/app/public
> +        cp -r ${cfg.package}/lib/flame/public/. /var/lib/flame/app/public/
> +        chmod -R u+w /var/lib/flame/app/public

Also tmpfiles
