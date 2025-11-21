From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polari: 46.0 -> 49.0
Date: Fri, 21 Nov 2025 16:53:12 +0000
Message-ID: <463424.rc2550394538@nixpkgs.nixlore.dev>
In-Reply-To: <463424.patch.ac0816b059b7@nixpkgs.nixlore.dev>
References: <463424@nixpkgs.nixlore.dev> <463424.patch.ac0816b059b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463424#discussion_r2550394538
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polari/package.nix b/pkgs/by-name/po/polari/package.nix
> @@ -44,15 +45,32 @@ stdenv.mkDerivation rec {
> [...]
> +    # without enabling telepathy-{idle,mission-control} services
> +    ./check_dbus_unconditionally.patch
> +
> +    # This fixes Tracker.SparqlError: table Resource already exists
> +    # and chat history spinning forever on second launch.
> +    # Fixes the race condition by ensuring all callers wait on the
> +    # same shared initialization promise
> +    ./fix_sparql_database_race.patch

This is written by me, but I can't submit it upstream because gitlab.gnome.org sets a limit on my newly created account ...
