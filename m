From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Sat, 13 Sep 2025 09:46:33 +0000
Message-ID: <425872.rc2346265574@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2346265574
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,312 @@
> [...]
> +          description = "The port that the BookLore api will listen on.";
> +          type = types.port;
> +          defaultText = "cfg.port + 1";
> +          default = cfg.port + 1;
> +        };
> +      };
> +
> +      nginx = {

Not really a requirement but I would appreciate seeing some ssl related nginx options, like specifying forceSSL or existing useACMEHost certificate. Maybe something like:
```
      forceSSL = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Whether or not to force the use of SSL.";
      };

      useACMEHost = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        example = "example.com";
        description = "A host of an existing Let's Encrypt certificate to use.";
      };
```

You could then do something like this:
```
    virtualHosts.${cfg.nginx.virtualHost} = {
        forceSSL = cfg.nginx.forceSSL;
        enableACME = lib.mkDefault (cfg.nginx.forceSSL && cfg.nginx.useACMEHost == null);
        useACMEHost = cfg.nginx.useACMEHost;
```
