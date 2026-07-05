From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Sun, 05 Jul 2026 21:17:01 +0000
Message-ID: <533961.rc3525646145@nixpkgs.nixlore.dev>
In-Reply-To: <533961.rc3525622636@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev> <533961.rc3525622636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#discussion_r3525646145
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qelectrotech/package.nix b/pkgs/by-name/qe/qelectrotech/package.nix
> @@ -65,16 +67,16 @@ stdenv.mkDerivation rec {
> [...]
> +    cp -r ../elements $out/share/qelectrotech
> +    cp -r ../titleblocks $out/share/qelectrotech
> +    cp -r ../lang $out/share/qelectrotech
> +    cp -r ../examples $out/share/qelectrotech
>  
>      mkdir -p $out/share/icons/hicolor
> -    cp -r ico $out/share/icons/hicolor
> +    cp -r ../ico $out/share/icons/hicolor

I kept these in the first commit intentionally because that commit should build on its own. After the no-KF5 build fix, the build reaches `installPhase`; without these `../...` source-tree paths it fails there because nixpkgs builds out of source and `misc/qelectrotech.desktop`, `elements`, `lang`, etc. are not in the build directory.

The second commit is limited to the runtime resource-path wrapper flags.
