From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Wed, 28 Jan 2026 15:30:53 +0000
Message-ID: <484169.rc2737204235@nixpkgs.nixlore.dev>
In-Reply-To: <484169.rc2735039698@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.rc2735039698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2737204235
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,88 @@
> [...]
> +  options.services.bentopdf = {
> +    enable = lib.mkEnableOption "bentopdf Privacy First PDF Toolkit";
> +
> +    package = lib.mkPackageOption pkgs "bentopdf" {
> +      extraDescription = ''
> +        To use the "normal mode" variant of bentopdf, which includes all socials, marketing and explanatory texts, set this option to `pkgs.bentopdf.override { simpleMode = false; }`.
> +      '';
> +    };

This is okay by me, we wait for the response of the upstream maintainers.

However, if we are to have simple mode disabled by default, I think we should have a proper option to turn it back on instead of forcing people to override the package attributes.
