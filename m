From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokemmo-installer: drop, pokemmo: init at 32920
Date: Sun, 23 Aug 2026 03:51:19 +0000
Message-ID: <554418.rc3837647471@nixpkgs.nixlore.dev>
In-Reply-To: <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
References: <554418@nixpkgs.nixlore.dev> <554418.patch.13c0c885f266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554418#discussion_r3837647471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemmo/package.nix b/pkgs/by-name/po/pokemmo/package.nix
> @@ -0,0 +1,208 @@
> [...]
> +      (makeDesktopItem (
> +        with finalAttrs;
> +        {
> +          name = pname;
> +          desktopName = pname;
> +          exec = meta.mainProgram;
> +          icon = "pokemmo";
> +          comment = meta.description;

It is an anti pattern to use pname like that. The desktopName must match several other things like wm class and icons, so it cannot change that easily.
