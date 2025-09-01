From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Mon, 01 Sep 2025 23:05:10 +0000
Message-ID: <439308.rc2314636652@nixpkgs.nixlore.dev>
In-Reply-To: <439308.rc2314575301@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev> <439308.rc2314575301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2314636652
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +    install -D assets/icon.svg $ASSETS_PATH/nordvpn.svg
> +    for file in assets/*; do
> +      install "$file" "$ASSETS_PATH/nordvpn-$(basename $file)"
> +    done
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/nordvpnd --set PATH ${

As far as I can tell, `nordvpnd` relies on those external binaries only. No need to accidentally give it access to others by extending the PATH.
