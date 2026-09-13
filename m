From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Sun, 13 Sep 2026 11:53:45 +0000
Message-ID: <555011.rc3999544569@nixpkgs.nixlore.dev>
In-Reply-To: <555011.rc3962262861@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev> <555011.rc3962262861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011#discussion_r3999544569
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -19,9 +19,21 @@ in
> [...]
> +        '';
> +      };
> +      webPackage = lib.mkPackageOption pkgs [ "opencloud" "web" ] {
> +        default = cfg.package.web;
> +      };
> +      idpWebPackage = lib.mkPackageOption pkgs [ "opencloud" "idp-web" ] {
> +        default = cfg.package.idp-web;
> +      };

add `defaultText = literalExpression "config.services.opencloud.package.idp-web`. This way, there is no need to build cfg.package.idp-web to obtain the string to be inserted in the manual.
