From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Fri, 20 Feb 2026 09:46:05 +0000
Message-ID: <492094.rc2832317555@nixpkgs.nixlore.dev>
In-Reply-To: <492094.rc2828536804@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.rc2828536804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r2832317555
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

The makefile should just be used by the default `buildPhase`.  You shouldn't need to set it at all.

Looking at the upstream makefile, it seems like it uses `cc`, not `gcc` which should be fine.
