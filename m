From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Tue, 03 Feb 2026 15:40:59 +0000
Message-ID: <471684.rc2759709549@nixpkgs.nixlore.dev>
In-Reply-To: <471684.rc2759231955@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev> <471684.rc2759231955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#discussion_r2759709549
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.settings.port;
> +    services = {
> +      redis.servers.websurfx =
> +        assert lib.assertMsg (
> +          !cfg.redis.enable || (cfg.redis.port != cfg.settings.port)
> +        ) "The websurfx redis and settings port need to differ.";

Hey, I couldn't get this to work.
But the current approach works and it looks cleaner in my opinion.
