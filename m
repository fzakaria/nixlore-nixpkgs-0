From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Fri, 20 Feb 2026 21:34:48 +0000
Message-ID: <455683.rc2835186766@nixpkgs.nixlore.dev>
In-Reply-To: <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2835186766
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  # Symlink the assets to $out
> +  postBuild = ''
> +    mkdir -p $out/assets/cubyz
> +    ln -s $cubAssets/* $out/assets/cubyz/.
> +    ln -s $src/assets/cubyz/* $out/assets/cubyz/.
> +
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    ln -s $src/assets/cubyz/logo.png $out/share/icons/hicolor/256x256/apps/cubyz.png

Why are you softlinking instead of copying? This will create a dependency on source and bloat the closure.
