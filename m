From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Wed, 03 Jun 2026 20:32:05 +0000
Message-ID: <521962.rc3351702536@nixpkgs.nixlore.dev>
In-Reply-To: <521962.rc3351511970@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.rc3351511970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3351702536
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -70,15 +76,46 @@ buildDotnetModule rec {
> [...]
> +      cp osu.iOS/Info.plist "$OSU_CONTENTS/Info.plist"
> +      chmod +w "$OSU_CONTENTS/Info.plist"
> +
> +      substituteInPlace "$OSU_CONTENTS/Info.plist" \
> +        --replace-fail "sh.ppy.osulazer" "sh.ppy.osu.lazer" \
> +        --replace-fail "<key>CFBundleIdentifier</key>" "<key>CFBundleExecutable</key><string>osu!</string><key>CFBundleIconFile</key><string>AppIcon</string><key>NSHighResolutionCapable</key><true/><key>CFBundleIdentifier</key>"
> +
> +      cp ./assets/lazer.png "$OSU_CONTENTS/Resources/AppIcon.png"

This is very standard behavior! The fix would be symlinking to the bin inside the bundle. I've done this route before, but it felt destructive to move then symlink.
