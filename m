From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Tue, 27 Oct 2026 19:09:04 +0000
Message-ID: <548454.rc4392996578@nixpkgs.nixlore.dev>
In-Reply-To: <548454.patch.682096be7038@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev> <548454.patch.682096be7038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#discussion_r4392996578
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/omniroute.nix b/nixos/modules/services/web-apps/omniroute.nix
> @@ -0,0 +1,129 @@
> [...]
> +            };
> +            OMNIROUTE_SHOW_LOG = lib.mkOption {
> +              type = lib.types.str;
> +              default = "1";
> +              description = ''
> +                Whether to expose the service logs to the system journal.
> +              '';
> +            };

```suggestion
            OMNIROUTE_SHOW_LOG = lib.mkOption {
              type = lib.types.bool;
              default = true;
              apply = value: if value then "1" else "0";
              description = ''
                Whether to expose the service logs to the system journal.
              '';
            };
```
