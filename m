From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.2.13 -> 2.2.14
Date: Thu, 23 Oct 2025 19:00:47 +0000
Message-ID: <454793.rc2456799309@nixpkgs.nixlore.dev>
In-Reply-To: <454793.patch.132f71fa5def@nixpkgs.nixlore.dev>
References: <454793@nixpkgs.nixlore.dev> <454793.patch.132f71fa5def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454793#discussion_r2456799309
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/miniflux.nix b/nixos/tests/miniflux.nix
> @@ -81,7 +81,7 @@ in
>            '';
>          };
>          systemd.services.postgresql-setup.postStart = lib.mkAfter ''
> -          psql -tAd miniflux -c 'CREATE EXTENSION hstore;'
> +          psql -tAd miniflux -c 'DROP EXTENSION IF EXISTS hstore;'
>          '';

This VM test has no state. The `IF EXISTS hstore` will never be `true`, because you replaced the `CREATE EXTENSION hstore` with it.

You can just drop this altogether:

```suggestion
```
