From: "smissingham" <smissingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-desktop: refactor
Date: Tue, 10 Mar 2026 15:11:36 +0000
Message-ID: <483392.rc2912481171@nixpkgs.nixlore.dev>
In-Reply-To: <483392.rc2870394658@nixpkgs.nixlore.dev>
References: <483392@nixpkgs.nixlore.dev> <483392.rc2870394658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483392#discussion_r2912481171
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -66,36 +64,85 @@ buildNpmPackage {
> [...]
> +        ''
> +          # Copy built resources
> +          mkdir -p $out/share/${packageName}
> +          cp -r prod/*-unpacked/{locales,resources{,.pak}} $out/share/${packageName}
> +
> +          # Create desktop icon
> +          mkdir -p $out/share/icons/hicolor/256x256/apps
> +          magick assets/icons/app/linux.png -resize 256x256 $out/share/icons/hicolor/256x256/apps/${packageName}.png

Fixed thx
