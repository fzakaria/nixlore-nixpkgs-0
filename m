From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Tue, 03 Nov 2026 15:23:26 +0000
Message-ID: <560248.rc4456698882@nixpkgs.nixlore.dev>
In-Reply-To: <560248.patch.9ccbe401e0bc@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.patch.9ccbe401e0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r4456698882
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
> @@ -19,6 +20,12 @@ let
>      hash = "sha256-5ykIQBvYKzGn9toXb2248ulvh22fJlE0mNQkilkWRYo=";
>    };
>  
> +  older-rasterbar = python3.pkgs.libtorrent-rasterbar.overrideAttrs (old: {
> +    buildInputs = (builtins.filter (p: p.pname != "libtorrent-rasterbar") old.buildInputs) ++ [
> +      libtorrent-rasterbar-2_0_x
> +    ];
> +  });

If this doesn't work my suggestion is to remove those changes and mark this package as `meta.broken = true` for now.
