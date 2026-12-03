From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ss14-launcher: Add aarch64-darwin support
Date: Thu, 03 Dec 2026 13:42:28 +0000
Message-ID: <596841.rc4785556066@nixpkgs.nixlore.dev>
In-Reply-To: <596841.patch.affa275f4d83@nixpkgs.nixlore.dev>
References: <596841@nixpkgs.nixlore.dev> <596841.patch.affa275f4d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596841#discussion_r4785556066
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ss14-launcher/package.nix b/pkgs/by-name/ss/ss14-launcher/package.nix
> @@ -128,14 +130,26 @@ buildDotnetModule {
> [...]
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    bundle="$out/Space Station 14.app"
> +    cp -r "PublishFiles/Space Station 14 Launcher.app/Contents/Resources/Space Station 14.app" "$bundle"
> +    chmod +x "$bundle/Contents/MacOS/SS14"
> +
> +    # "$out/Space Station 14.app/Contents/MacOS/SS14" loads "../Resources/arm64/bin/SS14.Loader.dll" as the main DLL
> +    mkdir -p "$bundle/Contents/Resources/arm64"
> +    ln -s "$out/lib/SS14.Launcher" "$bundle/Contents/Resources/arm64/bin"

Looking at how other GUI applications for macos are packaged ([alacritty](https://github.com/NixOS/nixpkgs/blob/64e0bdead1f71462445b8f497c41817b7a7139bf/pkgs/by-name/al/alacritty/package.nix#L111-L116), [avalonia-ilspy](https://github.com/NixOS/nixpkgs/blob/64e0bdead1f71462445b8f497c41817b7a7139bf/pkgs/by-name/av/avalonia-ilspy/package.nix#L84-L89)) it seems they create a folder in `$out/Applications`  that contains the bundle for the application. That means you should probably copy over the entire `PublishFiles/Space Station 14 Launcher.app` and replace its `PublishFiles/Space Station 14 Launcher.app/Contents/MacOS/SS14` with the one built by us, though I don't know if it would then properly look at `$out/Applications/Space Station 14 Launcher.app/Contents/Resources/Space Station 14.app`  for the loader...
