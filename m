From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemmo-installer: drop, pokemmo: init at 32920
Date: Sun, 23 Aug 2026 03:54:54 +0000
Message-ID: <554418.rc3837652453@nixpkgs.nixlore.dev>
In-Reply-To: <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev> <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418#discussion_r3837652453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemmo/update.sh b/pkgs/by-name/po/pokemmo/update.sh
> @@ -0,0 +1,64 @@
> [...]
> +  echo "error: could not determine launcher version from $launcher_url" >&2
> +  exit 1
> +fi
> +
> +old_revision="$(sed -n 's/.*version = "\([0-9][0-9]*\)";.*/\1/p' package.nix)"
> +old_launcher_version="$(sed -n 's/^  launcherVersion = "\([0-9][0-9]*\)";/\1/p' package.nix)"
> +
> +if [ "$old_revision" = "$revision" ] && [ "$old_launcher_version" = "$launcher_version" ]; then

Since we always have bash here, we do not need to fight with posix sh things.
