From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Mon, 01 Sep 2025 21:16:06 +0000
Message-ID: <439308.rc2314576256@nixpkgs.nixlore.dev>
In-Reply-To: <439308.patch.ab29c8ea7176@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev> <439308.patch.ab29c8ea7176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2314576256
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +  modPostBuild = ''
> +    patch -p0 < ${./gokogiri-xpath-expression.patch}
> +  '';
> +
> +  preBuild = ''
> +    # use path $out/bin instead of /usr/lib
> +    sed -i "s|/usr/lib/nordvpn|$out/bin|" internal/constants.go

Use substituteInPlace.
