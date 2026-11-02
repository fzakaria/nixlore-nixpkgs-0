From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Mon, 02 Nov 2026 08:56:32 +0000
Message-ID: <524420.rc4440459943@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4435995570@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4435995570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4440459943
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,356 @@
> [...]
> +      description = "Path to a .env file containing secret configuration values. Merged before configuration at runtime so its values take precedence.";
> +    };
> +
> +    port = mkOption {
> +      type = types.port;
> +      default = 8081;
> +      description = "The port caddy listens on";
> +    };

Actually, I think configuration for using caddy as an alternative reverse proxy should go into a separate PR, as discussed with the rest of the modularity: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4421275256. 

But, I think we should implement @keenanweaver's suggestion of adding a `webServer` options section, and that `port` should go there, I'm just not entirely sure how best to lay that out yet. I'll submit a review with those suggestions once I've figured that out.

edit: github didn't show me the earlier replies in this thread, oops
