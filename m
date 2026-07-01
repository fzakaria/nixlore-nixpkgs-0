From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archon-lite: add desktop entry
Date: Wed, 01 Jul 2026 06:19:54 +0000
Message-ID: <536137.rc3503676321@nixpkgs.nixlore.dev>
In-Reply-To: <536137.rc3492083323@nixpkgs.nixlore.dev>
References: <536137@nixpkgs.nixlore.dev> <536137.rc3492083323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536137#discussion_r3503676321
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archon-lite/package.nix b/pkgs/by-name/ar/archon-lite/package.nix
> @@ -11,10 +11,23 @@ let
> [...]
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/icons/hicolor/512x512/apps
> +    cp -r ${extracted}/usr/share/icons/hicolor/512x512/apps/'Archon App Lite.png' $out/share/icons/hicolor/512x512/apps/archon-lite.png
> +    chmod -R +w $out/share/
> +    test ! -e $out/share/icons/hicolor/0x0 # check for regression of https://github.com/electron-userland/electron-builder/issues/5294
> +    cp ${extracted}/'Archon App Lite.desktop' $out/share/applications/archon-lite.desktop
> +    sed -i 's@^Exec=AppRun --no-sandbox@Exec=archon-lite@g' $out/share/applications/archon-lite.desktop
> +    sed -i 's@^Icon=Archon App Lite@Icon=archon-lite@g' $out/share/applications/archon-lite.desktop

As far as my reading into the function goes, `substituteInPlace` fails loudly when replacement fails (at least when operating in `--replace-fail` mode) whereas `sed` could fail silently and cause issues with the build as a result.
