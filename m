From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Mon, 02 Feb 2026 17:03:49 +0000
Message-ID: <484169.rc2755364259@nixpkgs.nixlore.dev>
In-Reply-To: <484169.patch.ec60ef02e12d@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.patch.ec60ef02e12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2755364259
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

Any reason for `mkForce` here? I don't think we should be worried about people setting `services.bentopdf.nginx.virtualHost.root`, it'll fail evaluation anyway (duplicate assignment) and we should always allow them to use `mkForce` if they want to
