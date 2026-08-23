From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemmo-installer: drop, pokemmo: init at 32920
Date: Sun, 23 Aug 2026 03:55:30 +0000
Message-ID: <554418.rc3837653157@nixpkgs.nixlore.dev>
In-Reply-To: <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev> <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418#discussion_r3837653157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemmo/update.sh b/pkgs/by-name/po/pokemmo/update.sh
> @@ -0,0 +1,64 @@
> [...]
> +
> +zip_hash="$(nix --extra-experimental-features nix-command hash convert \
> +  --hash-algo sha256 --to sri "$zip_hash")"
> +
> +dmg_hash="$(nix-prefetch-url --quiet \
> +  "https://dl.pokemmo.com/PokeMMO-v${launcher_version}.dmg")"
> +dmg_hash="$(nix --extra-experimental-features nix-command hash convert \
> +  --hash-algo sha256 --to sri "$dmg_hash")"

```suggestion
zip_hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$zip_hash")"

dmg_hash="$(nix-prefetch-url --quiet "https://dl.pokemmo.com/PokeMMO-v${launcher_version}.dmg")"
dmg_hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$dmg_hash")"
```
