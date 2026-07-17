From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Fri, 17 Jul 2026 06:47:20 +0000
Message-ID: <536923.rc3600967429@nixpkgs.nixlore.dev>
In-Reply-To: <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r3600967429
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -26,6 +26,7 @@ in
>      };
>  
>      package = lib.mkPackageOption pkgs.python3Packages "nominatim-api" { };
> +    cliPackage = lib.mkPackageOption pkgs "nominatim" { };

We have a `ui` submodule with `package` option. I suggest to create `cli` submodule and move `cliPackage` to `cli.package`
