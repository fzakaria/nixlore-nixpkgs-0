From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: refactor sites dir interface
Date: Sun, 05 Apr 2026 20:02:41 +0000
Message-ID: <506644.rc3037292000@nixpkgs.nixlore.dev>
In-Reply-To: <506644.patch.f2cfbe07c399@nixpkgs.nixlore.dev>
References: <506644@nixpkgs.nixlore.dev> <506644.patch.f2cfbe07c399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506644#discussion_r3037292000
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -41,23 +45,41 @@ let
> [...]
> +      name = "drupal-sites-${hostName}";
> +      src = cfg.package;
> +
> +      installPhase = ''
> +        runHook preInstall
> +
> +        mkdir -p $out/sites
> +        cp -a ./share/php/${cfg.package.pname}${cfg.webRoot}/sites/. $out/sites/

Should we use `rsync` here also ?
