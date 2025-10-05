From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Sun, 05 Oct 2025 08:08:52 +0000
Message-ID: <425872.rc2404343953@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2404343953
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,330 @@
> [...]
> +          "/ws" = {
> +            proxyPass = "http://localhost:${toString cfg.api.port}/ws";
> +            recommendedProxySettings = lib.mkDefault true;
> +            extraConfig = ''
> +              proxy_http_version 1.1;  # Ensure HTTP 1.1 is used for WebSocket connection
> +              proxy_set_header Upgrade $http_upgrade;  # Pass the upgrade header
> +              proxy_set_header Connection 'upgrade';  # Pass the connection header
> +            '';

```suggestion
            proxyWebsockets = true;
```
