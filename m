From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: make libraries available at runtime
Date: Sat, 03 Oct 2026 16:51:34 +0000
Message-ID: <569793.rc4174006218@nixpkgs.nixlore.dev>
In-Reply-To: <569793.patch.508b820bdc40@nixpkgs.nixlore.dev>
References: <569793@nixpkgs.nixlore.dev> <569793.patch.508b820bdc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569793#discussion_r4174006218
X-GitHub-Login: SuperSandro2000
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

Is this propagated into the shell run inside the terminal? If so, I do not think we want to do this.
