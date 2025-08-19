From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 09:51:38 +0000
Message-ID: <434823.rc2284737172@nixpkgs.nixlore.dev>
In-Reply-To: <434823.rc2284714809@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev> <434823.rc2284714809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#discussion_r2284737172
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-explorer/package.nix b/pkgs/by-name/rt/rtklib-explorer/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doCheck = true;
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "CMAKE_INSTALL_DATAROOTDIR" "${placeholder "out"}/share")
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };

You don't strictly need this for auto-updates to work. With this, r-ryantm should certainly pick it up for auto-update, yes.

Since this package doesn't seem to be on [repology](https://repology.org/projects/?search=rtklib-explorer&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=), I'm not sure whether r-ryantm would pick it up without this, so let's keep it.

It also makes `nix-shell maintainers/scripts/update.nix` work.
