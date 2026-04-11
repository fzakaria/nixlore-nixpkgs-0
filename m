From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Sat, 11 Apr 2026 17:43:57 +0000
Message-ID: <505852.rc3068352982@nixpkgs.nixlore.dev>
In-Reply-To: <505852.rc3066227595@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.rc3066227595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3068352982
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
> @@ -89,7 +89,17 @@ stdenv.mkDerivation (finalAttrs: {
>      ./writable.patch
>      # https://gitlab.com/kicad/code/kicad/-/issues/15687
>      ./runtime_stock_data_path.patch
> -  ];
> +  ]
> +  ++ (
> +    if stable then # patch only works on stable 9/10

Actually, going to revert this. Doesn't work for the non-stable versions (they show up as 10.0, but they aren't compatible with the patch)
