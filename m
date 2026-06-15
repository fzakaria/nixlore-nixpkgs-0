From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/netbox: uplift
Date: Mon, 15 Jun 2026 18:54:07 +0000
Message-ID: <531455.rc3415819816@nixpkgs.nixlore.dev>
In-Reply-To: <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev> <531455.patch.7f7d069ad7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455#discussion_r3415819816
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -364,59 +642,54 @@ in
> [...]
> +                "${cfg.bind}"
> +                "--pythonpath"
> +                "${finalPackage}/opt/netbox/netbox"
> +              ]
> +              ++ cfg.gunicornArgs
> +            );
>              PrivateTmp = true;
> +            RuntimeDirectory = "netbox";

```suggestion
            RuntimeDirectory = "netbox";
            RuntimeDirectoryMode = "0750";
```
