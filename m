From: "twicefoldampersands" <twicefoldampersands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Sun, 08 Mar 2026 20:40:28 +0000
Message-ID: <497090.rc2902393380@nixpkgs.nixlore.dev>
In-Reply-To: <497090.rc2901690980@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.rc2901690980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2902393380
X-GitHub-Login: twicefoldampersands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    "USE_SDL2=1"
> +  ];
> +
> +  makefile = "Makefile";
> +
> +  preInstall = ''
> +    mkdir -p "$out/bin"
> +    substituteInPlace Makefile --replace "/usr/local/games/quake" "$out/bin/qss-m"

I tested this commit on my end: unfortunately, this also doesn't work. With `postPatch` or with `preInstall`, it either creates the `bin` directory but doesn't install the executable, or even fails to make the `bin` directory. I will unfortunately need to reject this commit.
