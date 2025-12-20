From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] affinity: init at 3.0.1
Date: Sat, 20 Dec 2025 12:24:35 +0000
Message-ID: <465881.rc2637085774@nixpkgs.nixlore.dev>
In-Reply-To: <465881.patch.83651dd351bf@nixpkgs.nixlore.dev>
References: <465881@nixpkgs.nixlore.dev> <465881.patch.83651dd351bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465881#discussion_r2637085774
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affinity/package.nix b/pkgs/by-name/af/affinity/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  fetchurl,
> +  undmg,
> +}:
> +
> +let
> +  # Binary DMGs for each Darwin arch
> +  macOSDmg = fetchurl {
> +    url = "https://downloads.affinity.studio/Affinity.dmg";

The source url should be an archived version from archive.org to counteract the url not being versioned. Otherwise the package will keep breaking with each version release, since the hash of the file changes constantly.

For example heres how its done for spotify: https://github.com/NixOS/nixpkgs/blob/c05bb128a50344bb128697b8cb834c4e4f361828/pkgs/by-name/sp/spotify/darwin.nix#L23
