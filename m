From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Wed, 03 Jun 2026 20:02:05 +0000
Message-ID: <521962.rc3351511970@nixpkgs.nixlore.dev>
In-Reply-To: <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3351511970
X-GitHub-Login: stepbrobd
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

application icon shows in `./result/Applications` in Finder but does not show if the game is executed with `./result/bin/osu!`
