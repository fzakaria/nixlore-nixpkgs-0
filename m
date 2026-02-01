From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Sun, 01 Feb 2026 17:22:36 +0000
Message-ID: <484169.rc2751648256@nixpkgs.nixlore.dev>
In-Reply-To: <484169.rc2735025843@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.rc2735025843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2751648256
X-GitHub-Login: Stunkymonkey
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

please review again. Its fixed now.
