From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgactive: init at 2.1.8
Date: Tue, 11 Aug 2026 07:14:31 +0000
Message-ID: <551368.rc3755947561@nixpkgs.nixlore.dev>
In-Reply-To: <551368.patch.e67448e7d43d@nixpkgs.nixlore.dev>
References: <551368@nixpkgs.nixlore.dev> <551368.patch.e67448e7d43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551368#discussion_r3755947561
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgactive.nix b/pkgs/servers/sql/postgresql/ext/pgactive.nix
> @@ -0,0 +1,96 @@
> [...]
> +    destDir="$TMPDIR/pgactive-install"
> +    meson install --no-rebuild --destdir "$destDir"
> +
> +    mkdir -p "$out"
> +    cp -r "$destDir${postgresql}/." "$out/"
> +
> +    runHook postInstall
> +  '';

I suggest you build with configure/make instead of meson, in which case this install-dance should be taken care of by `postgresqlBuildExtension` automatically.
