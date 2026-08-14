From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Fri, 14 Aug 2026 15:27:28 +0000
Message-ID: <544393.rc3785084854@nixpkgs.nixlore.dev>
In-Reply-To: <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3785084854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,176 @@
> [...]
> +      path = [ pkgs.xwayland ] ++ cfg.extraPackages;
> +      environment = {
> +        MOONSHINE_LOG = "moonshine=info";
> +      }
> +      // cfg.environment;
> +      serviceConfig = {
> +        User = cfg.user;
> +        SupplementaryGroups = [ "input" ];

We should set the input group also on cfg.user as otherwise commands like moonshine healthcheck will complain.
