From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-25.11] pretalx: 2025.2.0 -> 2025.2.1
Date: Thu, 04 Dec 2025 13:38:21 +0000
Message-ID: <467674.rc2589124600@nixpkgs.nixlore.dev>
In-Reply-To: <467674.rc2589119267@nixpkgs.nixlore.dev>
References: <467674@nixpkgs.nixlore.dev> <467674.rc2589119267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467674#discussion_r2589124600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -220,8 +234,8 @@ in
>              };
>              static = lib.mkOption {
>                type = lib.types.path;
> -              default = "${cfg.package.static}/";
> -              defaultText = lib.literalExpression "\${config.services.pretalx.package}.static}/";
> +              default = "${finalPackage.static}/";

Ah, we inherit it somewhere further up but use cfg.finalPackage further down.
