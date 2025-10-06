From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Mon, 06 Oct 2025 22:21:12 +0000
Message-ID: <425872.rc2408837907@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2408837907
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,330 @@
> [...]
> +                }
> +              }
> +            '';
> +          };
> +
> +          "/api/" = {
> +            proxyPass = "http://localhost:${toString cfg.api.port}";
> +            recommendedProxySettings = lib.mkDefault true;

If you want Kobo sync to work this should be
```suggestion
            recommendedProxySettings = lib.mkDefault true;
            extraConfig = ''
              proxy_set_header X-Forwarded-Port $server_port;
              proxy_buffer_size 128k;
              proxy_buffers 4 256k;
              proxy_busy_buffers_size 256k;
            '';
```
We also need to add:
```
    services.nginx.appendHttpConfig = ''
      large_client_header_buffers 8 32k; 
    '';
```
according to https://booklore-app.github.io/booklore-docs/docs/integration/kobo/
