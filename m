From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 21:37:33 +0000
Message-ID: <573013.rc4319131244@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4319131244
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +                      when nginx is enabled, or `127.0.0.1` and `settings.server.port` otherwise.
> +                    '';
> +                    example = "https://affine.example.com";
> +                  };
> +                  https = lib.mkOption {
> +                    type = lib.types.bool;
> +                    description = "Whether the server is served over HTTPS";
> +                    default = true;

```suggestion
                    default = cfg.nginx.enable && cfg.nginx.enableACME;
                    defaultText = lib.literalExpression "config.services.affine-server.nginx.enable && config.services.affine-server.nginx.enableACME";
```

with nginx disabled `externalUrl` would otherwise default to `https://127.0.0.1:3210`, when the server would be using HTTP
