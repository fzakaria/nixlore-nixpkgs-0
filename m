From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Sun, 05 Oct 2025 08:10:57 +0000
Message-ID: <425872.rc2404344689@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2404344689
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,330 @@
> [...]
> +
> +    services.mysql = lib.mkIf cfg.database.createLocally {
> +      enable = true;
> +
> +      settings = {
> +        bind_address = lib.mkIf (cfg.database.host != null) cfg.database.host;
> +        port = lib.mkIf (cfg.database.port != null) cfg.database.port;
> +      };

I really don't think it's a good idea for the `booklore` to decide what socket `mysql` should bind to. I would never expect this as a downstream user. If anything, `booklore` could default to connect to the address decided by `services.mysql` if `createLocally` is enabled.
