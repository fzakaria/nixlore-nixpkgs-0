From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setserial: undrop, adopt and fix build
Date: Tue, 16 Dec 2025 18:10:55 +0000
Message-ID: <469970.rc2624261693@nixpkgs.nixlore.dev>
In-Reply-To: <469970.rc2616437640@nixpkgs.nixlore.dev>
References: <469970@nixpkgs.nixlore.dev> <469970.rc2616437640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469970#discussion_r2624261693
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/setserial/package.nix b/pkgs/by-name/se/setserial/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  postConfigure = ''
> +    substituteInPlace Makefile \
> +      --replace-fail /usr/man/ /share/man/ \
> +      --replace-fail DESTDIR out
> +  '';
> +
> +  preInstall = ''mkdir -p "$out/bin" "$out/share/man/man8"'';

@Aleksanaa is this a blocker? If not, I hope we can get this merged.
