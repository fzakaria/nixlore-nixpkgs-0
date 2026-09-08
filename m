From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Tue, 08 Sep 2026 21:07:58 +0000
Message-ID: <555011.rc3962262861@nixpkgs.nixlore.dev>
In-Reply-To: <555011.patch.0231cda67904@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev> <555011.patch.0231cda67904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011#discussion_r3962262861
X-GitHub-Login: deadbaed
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

I tried to make the default `webPackage` and `idpWebPackage` follow the package defined in `cfg.package` after the refactor to avoid sub package mismatch, but it breaks the CI https://github.com/NixOS/nixpkgs/actions/runs/34276010627/job/102229456949?pr=555011#step:8:368

Does anyone have an idea how to that properly, or should I just abandon the change?
