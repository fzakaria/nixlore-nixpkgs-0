From: "macuguita" <macuguita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: create macOS .app bundle
Date: Sat, 29 Aug 2026 22:39:53 +0000
Message-ID: <557789.rc3887865999@nixpkgs.nixlore.dev>
In-Reply-To: <557789.rc3887851242@nixpkgs.nixlore.dev>
References: <557789@nixpkgs.nixlore.dev> <557789.rc3887851242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557789#discussion_r3887865999
X-GitHub-Login: macuguita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher/package.nix b/pkgs/by-name/pa/pandora-launcher/package.nix
> @@ -128,6 +128,15 @@ symlinkJoin {
> [...]
> +    if [ -d $out/Applications/PandoraLauncher.app ]; then
> +      rm -rf $out/Applications/PandoraLauncher.app
> +      mkdir -p $out/Applications/PandoraLauncher.app/Contents/MacOS
> +      ln -s ${pandora-launcher'}/Applications/PandoraLauncher.app/Contents/Info.plist $out/Applications/PandoraLauncher.app/Contents/Info.plist
> +      ln -s ${pandora-launcher'}/Applications/PandoraLauncher.app/Contents/Resources $out/Applications/PandoraLauncher.app/Contents/Resources
> +      ln -s $out/bin/pandora_launcher $out/Applications/PandoraLauncher.app/Contents/MacOS/pandora_launcher
> +    fi
>    '';

I reconstruct it because the executable in that bundle will have the unwrapped binary which would not have the correct environment variables when you open the bundle, prismlauncher's package also does this, but it is inside the `wrapQtAppsHook`
