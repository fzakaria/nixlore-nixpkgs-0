From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Tue, 25 Aug 2026 22:27:27 +0000
Message-ID: <555011.rc3858000573@nixpkgs.nixlore.dev>
In-Reply-To: <555011.patch.0231cda67904@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev> <555011.patch.0231cda67904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011#discussion_r3858000573
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -19,7 +19,10 @@ in
> [...]
>  
> -      package = lib.mkPackageOption pkgs "opencloud" { };
> +      # NOTE: for exsiting users of the "opencloud" package on nixos-unstable this would make them downgrade, which is not what they want.
> +      # I did this to reflect what is done on another web service with similar release cadence, forgejo.
> +      # Is there a way of having this behavior only for new users?
> +      package = lib.mkPackageOption pkgs "opencloud-production" { };
>        webPackage = lib.mkPackageOption pkgs [ "opencloud" "web" ] { };
>        idpWebPackage = lib.mkPackageOption pkgs [ "opencloud" "idp-web" ] { };

note to self: since the `opencloud` package can be customized now, find a way to make the default option for those 2 packages to be `cfg.package.web` and `cfg.package.idp-web`
