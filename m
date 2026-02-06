From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Fri, 06 Feb 2026 15:31:55 +0000
Message-ID: <484169.rc2774727783@nixpkgs.nixlore.dev>
In-Reply-To: <484169.rc2755364259@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.rc2755364259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2774727783
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    services.nginx = lib.mkIf cfg.nginx.enable {
> +      enable = lib.mkDefault true;
> +      virtualHosts."${cfg.domain}" = lib.mkMerge [
> +        cfg.nginx.virtualHost
> +        {
> +          root = lib.mkForce "${cfg.package}";

I see.

I tested locally as well and couldn't get it to work. It seems to be because accessing `config.services.bentopdf.nginx.virtualHost` does not give priority information. There might be a way around this, but I'm not familiar enough with the module system to know how, so let's leave it as is.
