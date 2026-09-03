From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: add support for configuring nginx, add nixos test
Date: Thu, 03 Sep 2026 00:49:09 +0000
Message-ID: <559239.rc3920024423@nixpkgs.nixlore.dev>
In-Reply-To: <559239.patch.70d5d0006dbb@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev> <559239.patch.70d5d0006dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239#discussion_r3920024423
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
> @@ -175,5 +196,25 @@ in
> [...]
> +          fastcgi_pass unix:${config.services.phpfpm.pools.${cfg.pool}.socket};
> +          fastcgi_index index.php;
> +          include ${config.services.nginx.package}/conf/fastcgi.conf;
> +        '';
> +      };
> +    };
> +
> +    systemd.services.nginx = mkIf cfg.nginx.enable {

Should not this rather be a dependency of the php-fpm pool?
