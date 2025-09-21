From: "brightmeows" <brightmeows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lampghost: init at 0.3.1
Date: Sun, 21 Sep 2025 13:16:44 +0000
Message-ID: <439591.rc2366226689@nixpkgs.nixlore.dev>
In-Reply-To: <439591.rc2366161351@nixpkgs.nixlore.dev>
References: <439591@nixpkgs.nixlore.dev> <439591.rc2366161351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439591#discussion_r2366226689
X-GitHub-Login: brightmeows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lampghost/package.nix b/pkgs/by-name/la/lampghost/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    xorg.libXxf86vm
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
> +    export GIO_MODULE_DIR="${glib-networking}/lib/gio/modules/"

I've tested, if without gsettings-desktop-schemas, this app's frontend cannot display correctly.
