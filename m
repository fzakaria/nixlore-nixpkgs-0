From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Wed, 03 Jun 2026 20:33:09 +0000
Message-ID: <521962.rc3351711758@nixpkgs.nixlore.dev>
In-Reply-To: <521962.rc3351503775@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.rc3351503775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3351711758
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -70,15 +76,46 @@ buildDotnetModule rec {
> [...]
> +      ln -s "$OSU_CONTENTS/Frameworks" "$out/lib/osu-lazer"
> +
> +      cp osu.iOS/Info.plist "$OSU_CONTENTS/Info.plist"
> +      chmod +w "$OSU_CONTENTS/Info.plist"
> +
> +      substituteInPlace "$OSU_CONTENTS/Info.plist" \
> +        --replace-fail "sh.ppy.osulazer" "sh.ppy.osu.lazer" \
> +        --replace-fail "<key>CFBundleIdentifier</key>" "<key>CFBundleExecutable</key><string>osu!</string><key>CFBundleIconFile</key><string>AppIcon</string><key>NSHighResolutionCapable</key><true/><key>CFBundleIdentifier</key>"

Info.plist generally will provide hints to the operating system, but isn't the final say on input mechanisms, this would be a binary issue.
