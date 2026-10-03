From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: make libraries available at runtime
Date: Sat, 03 Oct 2026 17:57:23 +0000
Message-ID: <569793.rc4174218848@nixpkgs.nixlore.dev>
In-Reply-To: <569793.rc4174006218@nixpkgs.nixlore.dev>
References: <569793@nixpkgs.nixlore.dev> <569793.rc4174006218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569793#discussion_r4174218848
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
> @@ -299,7 +299,21 @@ buildPythonApplication rec {
>          ncurses.dev
>          shader-slang
>        ]
> -    }"
> +    }" \
> +      --suffix LD_LIBRARY_PATH : "${

Unfortunately yes. I've replaced this by patching the `.so` strings in the source with absolute paths.
