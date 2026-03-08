From: "twicefoldampersands" <twicefoldampersands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Sun, 08 Mar 2026 20:38:46 +0000
Message-ID: <497090.rc2902390563@nixpkgs.nixlore.dev>
In-Reply-To: <497090.rc2901690774@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.rc2901690774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2902390563
X-GitHub-Login: twicefoldampersands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    "VORBISLIB=vorbis"
> +    "SDL_CONFIG=sdl2-config"
> +    "USE_SDL2=1"
> +  ];
> +
> +  makefile = "Makefile";
> +
> +  preInstall = ''

I tested this commit on my end, and unfortunately it doesn't work, leaving no executable in the `bin` folder.  QSS-M is based on QSS, which is itself based on Quakespasm: despite the two forks of difference, the build system was hardly ever changed, even the official release script used by QSS-M being hacky shell scripts. The `preInstall` hack used here is an unfortunate requirement.
