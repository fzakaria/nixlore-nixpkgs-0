From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Mon, 02 Feb 2026 17:04:00 +0000
Message-ID: <484169.rc2755365009@nixpkgs.nixlore.dev>
In-Reply-To: <484169.patch.ec60ef02e12d@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.patch.ec60ef02e12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2755365009
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,112 @@
> [...]
> +    };
> +
> +    services.caddy = lib.mkIf cfg.caddy.enable {
> +      enable = lib.mkDefault true;
> +      virtualHosts."${cfg.domain}" = lib.mkMerge [
> +        cfg.caddy.virtualHost
> +        {
> +          hostName = lib.mkForce cfg.domain;

Ditto
