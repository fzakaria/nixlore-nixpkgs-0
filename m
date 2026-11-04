From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use services.locate.output as plocate's default database
Date: Wed, 04 Nov 2026 14:33:02 +0000
Message-ID: <582728.rc4468838602@nixpkgs.nixlore.dev>
In-Reply-To: <582728.patch.6354d4ad9572@nixpkgs.nixlore.dev>
References: <582728@nixpkgs.nixlore.dev> <582728.patch.6354d4ad9572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582728#discussion_r4468838602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -10,6 +10,14 @@ let
> [...]
> +
> +  # plocate has its default database path compiled in. Rebuild it with `output`
> +  # so that manual `updatedb` and `locate` use the same database as the systemd unit.
> +  package =
> +    if isPLocate && cfg.package ? override then
> +      cfg.package.override { dbPath = cfg.output; }
> +    else
> +      cfg.package;

```suggestion
  package = if isPLocate then 
    cfg.package.override { dbPath = cfg.output; }
  else
    cfg.package;
```
any package can be overwritten
