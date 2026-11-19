From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lookout: 0.3.11 -> 0.4.2
Date: Thu, 19 Nov 2026 18:01:48 +0000
Message-ID: <587418.rc4632946943@nixpkgs.nixlore.dev>
In-Reply-To: <587418.patch.eda9b07ea267@nixpkgs.nixlore.dev>
References: <587418@nixpkgs.nixlore.dev> <587418.patch.eda9b07ea267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587418#discussion_r4632946943
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lookout/package.nix b/pkgs/by-name/lo/lookout/package.nix
> @@ -84,42 +78,35 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    npm run build -w @lookout/shared
> -    npm run build -w @lookout/react
> -    npm run build -w @lookout/desktop
> +  postInstall = ''
> +    install -Dm644 clients/native/packaging/linux/com.hackclub.lookout.desktop $out/share/applications/com.hackclub.lookout.desktop
> +    install -Dm644 clients/native/assets/app-icon.png $out/share/icons/hicolor/128x128/apps/com.hackclub.lookout.png
> +    substituteInPlace $out/share/applications/com.hackclub.lookout.desktop \
> +      --replace "Exec=lookout" "Exec=$out/bin/lookout"

Please don't put absolute store paths in `Exec` and `Icon` in [xdg desktop entries](https://specifications.freedesktop.org/desktop-entry-spec/latest/). Desktop environments like GNOME tend to _copy_ such files to `~/.config/autostart` when they are marked for automatic startup. Since these copies don't get their own gcroot their store path references will go inevitably go stale. Please use the basename of executables (assuming its available in `$out/bin/` and `$PATH`) and icons (`$out/share/{pixmap,icons}`) instead.
