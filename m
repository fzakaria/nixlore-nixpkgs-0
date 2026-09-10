From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Thu, 10 Sep 2026 13:05:46 +0000
Message-ID: <551448.rc3979351703@nixpkgs.nixlore.dev>
In-Reply-To: <551448.rc3797204337@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.rc3797204337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3979351703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flame.nix b/nixos/modules/services/web-apps/flame.nix
> @@ -0,0 +1,577 @@
> [...]
> +
> +        mkdir -p /var/lib/flame/app/utils/init
> +        for entry in ${cfg.package}/lib/flame/utils/init/*; do
> +          name=$(basename "$entry")
> +          if [ "$name" != "initialConfig.json" ]; then
> +            ln -s "$entry" /var/lib/flame/app/utils/init/"$name"
> +          fi
> +        done

Sigh, I just almost never use DynamicUser as you pretty quickly hit issues like this, but oh well.
