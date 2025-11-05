From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stegsnow: init at 20130616-8
Date: Wed, 05 Nov 2025 09:21:06 +0000
Message-ID: <458693.rc2493641604@nixpkgs.nixlore.dev>
In-Reply-To: <458693.patch.d7bf46e113f3@nixpkgs.nixlore.dev>
References: <458693@nixpkgs.nixlore.dev> <458693.patch.d7bf46e113f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458693#discussion_r2493641604
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stegsnow/package.nix b/pkgs/by-name/st/stegsnow/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    for i in $(cat debian/patches/series); do
> +      patch -p1 < "debian/patches/$i"
> +    done
> +
> +    substituteInPlace Makefile \
> +      --replace-fail 'snow:' 'stegsnow:' \
> +
> +    mv snow.1 stegsnow.1

the manpage still refers to "snow", not "stegsnow"
