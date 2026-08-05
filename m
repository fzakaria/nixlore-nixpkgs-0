From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptvnator: init at 0.22.0
Date: Wed, 05 Aug 2026 16:23:04 +0000
Message-ID: <540929.rc3722244559@nixpkgs.nixlore.dev>
In-Reply-To: <540929.patch.e6f4ac0c31ba@nixpkgs.nixlore.dev>
References: <540929@nixpkgs.nixlore.dev> <540929.patch.e6f4ac0c31ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540929#discussion_r3722244559
X-GitHub-Login: doronbehar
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

Just use `electron_41` as is here and everywhere else.
