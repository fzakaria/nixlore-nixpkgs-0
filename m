From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Tue, 18 Aug 2026 21:02:17 +0000
Message-ID: <551448.rc3807900291@nixpkgs.nixlore.dev>
In-Reply-To: <551448.rc3797204337@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.rc3797204337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3807900291
X-GitHub-Login: DerGrumpf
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

I tried systemd.tmpfiles.rules and BindPaths first but both hit DynamicUser ownership issues, so I ended up building a symlink tree once at build time and populating it into StateDirectory in preStart instead, same self-healing behavior without the runtime rm -rf/re-copy loop, verified in a local VM test. Open to a different approach on that last point if you'd prefer.
