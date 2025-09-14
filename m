From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: add darwin support
Date: Sun, 14 Sep 2025 16:22:43 +0000
Message-ID: <442932.rc2347420146@nixpkgs.nixlore.dev>
In-Reply-To: <442932.rc2347418346@nixpkgs.nixlore.dev>
References: <442932@nixpkgs.nixlore.dev> <442932.rc2347418346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442932#discussion_r2347420146
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
> @@ -21,97 +21,139 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    passthru.updateScript = nix-update-script { };
> +
> +    meta = meta // {
> +      platforms = lib.platforms.linux;

Should be resolved in 7e61751a3d5ad290254218cac31b51e60f102d87 with the addition of `lib.intersectLists lib.platforms.linux lib.platforms.x86_64`
