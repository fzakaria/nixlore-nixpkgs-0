From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Wed, 28 Jan 2026 15:25:37 +0000
Message-ID: <484169.rc2737179966@nixpkgs.nixlore.dev>
In-Reply-To: <484169.rc2735025843@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.rc2735025843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2737179966
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,88 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    # The nginx config is derived from: https://github.com/alam00000/bentopdf/blob/d9561d79b9eef5b0853dc8bfb3ef7cc9323a47c7/docs/self-hosting/nginx.md
> +    services.nginx = lib.mkIf cfg.virtualHost.nginx.enable {
> +      enable = lib.mkDefault true;
> +      virtualHosts."${cfg.virtualHost.domain}" = {
> +        root = "${cfg.package}";
> +
> +        locations."/" = {

I think this is fine, as most people probably want it to be served alongside their existing nginx/caddy config.

We could do the same as it is done for zabbix for example, which allows further configuration of the virtual host, but I think it is complicating too much tbh: https://github.com/NixOS/nixpkgs/blob/1cd347bf3355fce6c64ab37d3967b4a2cb4b878c/nixos/modules/services/web-apps/zabbix.nix#L210-L224

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22nginx%2Fvhost-options.nix%22&type=code

(The same exists for caddy)
