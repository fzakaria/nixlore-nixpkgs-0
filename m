From: "twicefoldampersands" <twicefoldampersands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Sun, 08 Mar 2026 20:44:41 +0000
Message-ID: <497090.rc2902397792@nixpkgs.nixlore.dev>
In-Reply-To: <497090.rc2901691177@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.rc2901691177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2902397792
X-GitHub-Login: twicefoldampersands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    "SDL_CONFIG=sdl2-config"
> +    "USE_SDL2=1"
> +  ];
> +
> +  makefile = "Makefile";
> +
> +  preInstall = ''
> +    mkdir -p "$out/bin"

Despite the recency of this project, it uses old-style Makefiles, ones that are upwards of a decade old in some of the lines written as well. These kinds of patches also had to be used in the package definition for Quakespasm, which uses a very similar `Makefile` and employs even more hacks to manage macOS support.
