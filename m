From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] googleearth-pro: 7.3.7.1155 -> 7.3.7.1327
Date: Sun, 06 Dec 2026 14:49:22 +0000
Message-ID: <586151.rc4817282547@nixpkgs.nixlore.dev>
In-Reply-To: <586151.patch.466497c9955f@nixpkgs.nixlore.dev>
References: <586151@nixpkgs.nixlore.dev> <586151.patch.466497c9955f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586151#discussion_r4817282547
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/googleearth-pro/package.nix b/pkgs/by-name/go/googleearth-pro/package.nix
> @@ -109,7 +109,13 @@ stdenv.mkDerivation rec {
>      # Add desktop config file and icons
>      mkdir -p $out/share/{applications,icons/hicolor/{16x16,22x22,24x24,32x32,48x48,64x64,128x128,256x256}/apps,pixmaps}
>      ln -s $out/opt/google/earth/pro/google-earth-pro.desktop $out/share/applications/google-earth-pro.desktop
> -    sed -i -e "s|Exec=.*|Exec=$out/bin/googleearth-pro|g" $out/opt/google/earth/pro/google-earth-pro.desktop
> +    sed -i -e "s|Exec=.*|Exec=$out/bin/googleearth-pro|g" -e "/^MultipleArgs=/d" $out/opt/google/earth/pro/google-earth-pro.desktop

consider using substituteInPlace or desktop-file-edit instead of sed
