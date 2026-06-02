From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Tue, 02 Jun 2026 20:58:04 +0000
Message-ID: <521962.rc3344377046@nixpkgs.nixlore.dev>
In-Reply-To: <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3344377046
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -71,14 +77,43 @@ buildDotnetModule rec {
> [...]
> +        --replace-fail "<key>CFBundleIdentifier</key>" "<key>CFBundleExecutable</key><string>osu!</string><key>CFBundleIconFile</key><string>AppIcon</string><key>NSHighResolutionCapable</key><true/><key>CFBundleIdentifier</key>"
> +
> +      cp ./assets/lazer.png "$OSU_CONTENTS/Resources/AppIcon.png"
> 
> -    ln -sft $out/lib/${pname} ${SDL2}/lib/libSDL2${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
> +      makeWrapper "$out/lib/osu-lazer/osu!" "$OSU_CONTENTS/MacOS/osu!" \
> +        --set OSU_EXTERNAL_UPDATE_PROVIDER 1 \
> +        --set OSU_DISABLE_ERROR_REPORTING 1

This recently got removed for linux, shouldn't be needed for darwin either. 
```suggestion
        --set OSU_EXTERNAL_UPDATE_PROVIDER 1
```
