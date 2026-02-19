From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Thu, 19 Feb 2026 15:29:28 +0000
Message-ID: <492094.rc2828536804@nixpkgs.nixlore.dev>
In-Reply-To: <492094.patch.1c578d770487@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.patch.1c578d770487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r2828536804
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    gtk3
> +    libadwaita
> +    glib
> +    gobject-introspection
> +  ];
> +  buildPhase = ''
> +    runHook preBuild
> +    gcc -fPIC -shared ./Source/GTK-NoCSD.c -o libgtk-nocsd.so.0 \

This should use `$CC` instead of `gcc` to support other stdenvs.

EDIT: It'd probably be even better to use the upstream Makefile.  Then, we likely wouldn't need a custom `buildPhase` at all.
