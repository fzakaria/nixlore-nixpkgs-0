From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Wed, 24 Sep 2025 17:28:18 +0000
Message-ID: <428742.rc2376517490@nixpkgs.nixlore.dev>
In-Reply-To: <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r2376517490
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,107 +1,200 @@
> [...]
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]}
> -    )
> +    mkdir -p $out/share/github-desktop
> +
> +    # transpose [name][size] into [size][name]
> +    for icon in app/static/logos/*.png; do
> +      basename="$(basename "$icon")"
> +      size="''${basename%.png}"

You can just do `size="$(basename "$icon" .png)"` I think. A nice feature of the `basename` command that is good to know.
