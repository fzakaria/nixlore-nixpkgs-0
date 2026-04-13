From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 3.0.8 -> 3.2.4
Date: Mon, 13 Apr 2026 13:51:05 +0000
Message-ID: <505244.rc3073434803@nixpkgs.nixlore.dev>
In-Reply-To: <505244.patch.e7912e767871@nixpkgs.nixlore.dev>
References: <505244@nixpkgs.nixlore.dev> <505244.patch.e7912e767871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505244#discussion_r3073434803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
> @@ -18,8 +18,7 @@ let
>      ++ lib.optionals (gimp.majorVersion == "2.0") [
>        ''--prefix GTK_PATH : "${gnome-themes-extra}/lib/gtk-2.0"''
>      ];
> -  exeVersion =
> -    if gimp.majorVersion == "2.0" then lib.versions.majorMinor gimp.version else gimp.majorVersion;
> +  exeVersion = lib.versions.majorMinor gimp.version;

We still have the 2.0 version for darwin around
