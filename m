From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-image-renderer: 3.12.7 -> 4.0.14
Date: Sun, 14 Sep 2025 03:58:01 +0000
Message-ID: <442687.rc2347105354@nixpkgs.nixlore.dev>
In-Reply-To: <442687.rc2346904086@nixpkgs.nixlore.dev>
References: <442687@nixpkgs.nixlore.dev> <442687.rc2346904086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442687#discussion_r2347105354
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

Apologies. Here's partly the reason for me misunderstanding this.

I knew nixpkgs disallows IFD.

I remember whenever I run `nix flake show` in my **dotfiles** (where I use `applyPatches` on nixpkgs source and so I do IFD)
```
error: cannot build '/nix/store/...-nixpkgs-patched.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
```

I could do `nix flake show --option allow-import-from-derivation true` OR `nix flake show --allow-import-from-derivation` to allow IFD usually. So I kind of assumed IFD is disabled by default and I had to enable it.

As of now after reading your reply, I read the IFD docs in nix.dev documentation and says IFD is enabled by default.

I have tried
- `nix build .#grafana-image-renderer --option allow-import-from-derivation false` and it still succeeds
- whereas `nix-build -A grafana-image-renderer` fails

Thank you, I know now not to trust nix3-cli for this. I also disabled IFD globally. We can resolve this thread now
