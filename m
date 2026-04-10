From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Fri, 10 Apr 2026 19:02:09 +0000
Message-ID: <505852.rc3066227595@nixpkgs.nixlore.dev>
In-Reply-To: <505852.patch.21302d533131@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.patch.21302d533131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3066227595
X-GitHub-Login: SuperSandro2000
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

Shouldn't this use lib.versionAtLeast/versionOlder?
