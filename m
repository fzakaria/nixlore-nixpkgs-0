From: "Mr-Banana-Egg" <Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Fri, 20 Feb 2026 03:43:07 +0000
Message-ID: <492094.rc2831213887@nixpkgs.nixlore.dev>
In-Reply-To: <492094.rc2828536804@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.rc2828536804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r2831213887
X-GitHub-Login: Mr-Banana-Egg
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

How do you suggest I compile it  without using my custom `buildPhase`.
I currently changed it to (I assume you meant like this or is there a better way):
```
  buildPhase = ''
    runHook preBuild
    make
    runHook postBuild
  '';
```
and the suggested  `$CC` is not used in the makefile it uses `gcc` for compilation (and can not be changed without a patch).
