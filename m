From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Thu, 06 Nov 2025 15:59:01 +0000
Message-ID: <427723.rc2499629020@nixpkgs.nixlore.dev>
In-Reply-To: <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev> <427723.patch.9a0604e2c4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#discussion_r2499629020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
> @@ -0,0 +1,283 @@
> [...]
> +
> +      socks5.port = lib.mkOption {
> +        type = lib.types.port;
> +        default = 9050;
> +        description = ''
> +          The port number of the SOCKS5 proxy.
> +        '';
> +      };

```suggestion
      socks5 = {
        enable = lib.mkEnableOption "connecting to a SOCKS5 proxy for outgoing connections";

        ip = lib.mkOption {
          type = lib.types.str;
          default = "127.0.0.1";
          description = ''
            IP address of the SOCKS5 proxy to connect to.
          '';
        };

        port = lib.mkOption {
          type = lib.types.port;
          default = 9050;
          description = ''
            The port number of the SOCKS5 proxy.
          '';
        };
      };
```
only a nit
