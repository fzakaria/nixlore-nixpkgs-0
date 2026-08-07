From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptvnator: init at 0.22.0
Date: Fri, 07 Aug 2026 02:49:21 +0000
Message-ID: <540929.rc3733093107@nixpkgs.nixlore.dev>
In-Reply-To: <540929.rc3722244559@nixpkgs.nixlore.dev>
References: <540929@nixpkgs.nixlore.dev> <540929.rc3722244559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540929#discussion_r3733093107
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +    rm -f apps/electron-backend/src/app/options/electron-builder.metadata.generated.json
> +  '';
> +
> +  preConfigure = ''
> +    export HOME="$NIX_BUILD_TOP/home"
> +    mkdir -p "$HOME"
> +
> +    cp -rL "${finalAttrs.electron.dist}" "$HOME/.electron-dist"

I had aliased it as `electron = electron_41;` thinking it would make future Electron version bumps easier. But the pinned `electron_41` is more explicit and idiomatic, so I dropped the alias and reference `electron_41` directly everywhere now.
