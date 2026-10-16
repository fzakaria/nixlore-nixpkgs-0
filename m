From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemmo-installer: drop, pokemmo: init at 32920
Date: Fri, 16 Oct 2026 00:35:45 +0000
Message-ID: <554418.rc4289679391@nixpkgs.nixlore.dev>
In-Reply-To: <554418.rc4057296593@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev> <554418.rc4057296593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418#discussion_r4289679391
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemmo/package.nix b/pkgs/by-name/po/pokemmo/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +                [ "$(cat "$POKEMMO_HOME/.data-path")" \
> +                  != "$POKEMMO_DATA" ]; then
> +                rm -rf "$POKEMMO_HOME/data"
> +                mkdir --parents "$POKEMMO_HOME/data/mods"
> +                for entry in "$POKEMMO_DATA"/data/*; do
> +                  name=$(basename "$entry")
> +                  [ "$name" = mods ] ||
> +                    ln --symbolic "$entry" "$POKEMMO_HOME/data/$name"

Sorry for missing this. Added `--force --no-dereference` so an existing link to a directory gets replaced instead of having a new link created inside it. In practice the loop runs right after `rm -rf "$POKEMMO_HOME/data"` and `mkdir`, so the links shouldn't exist at that point, but this makes it safe either way.
