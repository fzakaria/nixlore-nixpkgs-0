From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Mon, 17 Nov 2025 18:43:16 +0000
Message-ID: <455928.rc2535157589@nixpkgs.nixlore.dev>
In-Reply-To: <455928@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#discussion_r2535157589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +      CYPRESS_INSTALL_BINARY = 0; # Stops Cypress from trying to download binaries
> +
> +      postInstall = ''
> +        cp -r dist $out/lib/node_modules/uptime-kuma/
> +
> +        # remove references to nodejs source
> +        rm -r $out/lib/node_modules/uptime-kuma/node_modules/@louislam/sqlite3/build-tmp-napi-v6

```suggestion
        rm -r $out/lib/node_modules/uptime-kuma/node_modules/@louislam/sqlite3/build-tmp-napi-v*
```
