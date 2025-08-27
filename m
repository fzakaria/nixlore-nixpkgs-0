From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] font-adobe-{100dpi,75dpi,utopia-{100dpi,75dpi,type1}}: refactor, move to pkgs/by-name & rename from xorg namespace
Date: Wed, 27 Aug 2025 22:17:23 +0000
Message-ID: <437110.rc2305406607@nixpkgs.nixlore.dev>
In-Reply-To: <437110.rc2304514735@nixpkgs.nixlore.dev>
References: <437110@nixpkgs.nixlore.dev> <437110.rc2304514735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437110#discussion_r2305406607
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -333,47 +335,6 @@ self: with self; {
> [...]
> -        pkg-config
> -        bdftopcf
> -        fontutil
> -        mkfontscale
> -      ];
> -      buildInputs = [ fontutil ];
> -      configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
> -      postPatch = ''substituteInPlace configure --replace 'MAPFILES_PATH=`pkg-config' 'MAPFILES_PATH=`$PKG_CONFIG' '';

at least `.#pkgsCross.aarch64-multiplatform.font-adobe-{100dpi,75dpi,utopia-{100dpi,75dpi,type1}}` all build fine on my "cherry-picked on nixos-unstable" local branch
