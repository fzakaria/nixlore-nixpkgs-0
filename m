From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Fri, 03 Jul 2026 00:35:21 +0000
Message-ID: <527821.rc3516781620@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435364360@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435364360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516781620
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,254 @@
> [...]
> +        serviceConfig.SupplementaryGroups = [ "iocaine" ];
> +      };
> +
> +      caddy = mkIf hasUDSbind {
> +        requires = [ "iocaine.service" ];
> +        after = [ "iocaine.service" ];
> +        serviceConfig.SupplementaryGroups = [ "iocaine" ];
> +      };

https://nginx.org/en/docs/http/ngx_http_core_module.html#error_page

e.g.

```
error_page 421 502 @otherlocation;
```
