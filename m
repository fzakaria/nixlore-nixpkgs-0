From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Sun, 26 Apr 2026 14:17:07 +0000
Message-ID: <474696.rc3143609484@nixpkgs.nixlore.dev>
In-Reply-To: <474696.r4177020797@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev> <474696.r4177020797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#discussion_r3143609484
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4-qt/package.nix b/pkgs/by-name/sh/shadps4-qt/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +      cd "$out"
> +
> +      git rev-parse --short=8 HEAD > $out/COMMIT
> +      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH
> +
> +      pushd externals
> +      git submodule update --init --recursive \
> +        sdl3 \

Can we use `sdl3` from nixpkgs?
