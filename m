From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nexusmods-app: 0.14.3 -> 0.15.2
Date: Fri, 15 Aug 2025 20:39:02 +0000
Message-ID: <433654.rc2279846693@nixpkgs.nixlore.dev>
In-Reply-To: <433654.patch.ee180d457a96@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev> <433654.patch.ee180d457a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654#discussion_r2279846693
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/game-hashes/update.sh b/pkgs/by-name/ne/nexusmods-app/game-hashes/update.sh
> @@ -0,0 +1,50 @@
> [...]
> +  echo "Already up to date"
> +  exit
> +fi
> +
> +old_release_escaped=$(echo "$old_release" | sed 's#[$^*\\.[|]#\\&#g')
> +new_release_escaped=$(echo "$new_release" | sed 's#[$^*\\.[|]#\\&#g')
> +current_url=$(nix-instantiate --eval --raw --attr nexusmods-app.gameHashes.url)
> +url=$(echo "$current_url" | sed "s|$old_release_escaped|$new_release_escaped|")

```suggestion
old_url=$(nix-instantiate --eval --raw --attr nexusmods-app.gameHashes.url)
url=$(echo "$old_url" | sed "s|$old_release_escaped|$new_release_escaped|")
```

For consistency with `$old_release`
