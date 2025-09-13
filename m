From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-image-renderer: 3.12.7 -> 4.0.14
Date: Sat, 13 Sep 2025 19:15:46 +0000
Message-ID: <442687.rc2346904086@nixpkgs.nixlore.dev>
In-Reply-To: <442687.patch.3d3c1c1ddb2a@nixpkgs.nixlore.dev>
References: <442687@nixpkgs.nixlore.dev> <442687.patch.3d3c1c1ddb2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442687#discussion_r2346904086
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-image-renderer/package.nix b/pkgs/by-name/gr/grafana-image-renderer/package.nix
> @@ -14,18 +14,18 @@
> [...]
>  
>    offlineCache = fetchYarnDeps {
>      yarnLock = src + "/yarn.lock";
> -    hash = "sha256-lV+4r+5E55J4H1zl05SimxIhGVD/PvEkIr3j1yhZS4o=";
> +    hash = "sha256-xZrIoQlPeyGTbFRUQ0M8Tc6YpzsC5IACW0bbZ+HnsOQ=";
>    };
>  
>    packageJSON = ./package.json;

We can devendor the package.json.

also remove the `Notes for the upgrade` in this file, line 10.

I built it after removing package.json and this line `packagejson = ./package.json;`, there's no diff
```console
# fish shell
$ diff (tree /nix/store/5a4zs21vrpa3blwgd35z6pzbz0v3zhdq-renderer-4.0.14 | psub) (tree /nix/store/i95c8lx1c
krfkjj1l838l1x1g3c2n57p-renderer-4.0.14 | psub)
1c1
< /nix/store/5a4zs21vrpa3blwgd35z6pzbz0v3zhdq-renderer-4.0.14
---
> /nix/store/i95c8lx1ckrfkjj1l838l1x1g3c2n57p-renderer-4.0.14
$ diff -r /nix/store/5a4zs21vrpa3blwgd35z6pzbz0v3zhdq-renderer-4.0.14 /nix/store/i95c8lx1ckrfkjj1l838l1x1g3c2n57p-renderer-4.0.14
diff '--color=auto' -r /nix/store/5a4zs21vrpa3blwgd35z6pzbz0v3zhdq-renderer-4.0.14/bin/grafana-image-renderer /nix/store/i95c8lx1ckrfkjj1l838l1x1g3c2n57p-renderer-4.0.14/bin/grafana-image-renderer
2c2
< /nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node /nix/store/5a4zs21vrpa3blwgd35z6pzbz0v3zhdq-renderer-4.0.14/libexec/grafana-image-renderer/build/app.js $@
---
> /nix/store/r4557ald6zn4dzmvgh8na9vwnwzgrjgc-nodejs-22.19.0/bin/node /nix/store/i95c8lx1ckrfkjj1l838l1x1g3c2n57p-renderer-4.0.14/libexec/grafana-image-renderer/build/app.js $@
```
