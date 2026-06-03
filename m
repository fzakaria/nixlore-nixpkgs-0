From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Wed, 03 Jun 2026 19:59:32 +0000
Message-ID: <521962.rc3351497608@nixpkgs.nixlore.dev>
In-Reply-To: <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.patch.1ab09e095d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3351497608
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
> @@ -70,15 +76,46 @@ buildDotnetModule rec {
> [...]
> +      OSU_CONTENTS="$OSU_APP/Contents"
> +      mkdir -p "$OSU_CONTENTS/MacOS" "$OSU_CONTENTS/Resources"
> +
> +      # Move game in but keep a symlink so $out/bin/osu! still resolves
> +      mv "$out/lib/osu-lazer" "$OSU_CONTENTS/Frameworks"
> +      ln -s "$OSU_CONTENTS/Frameworks" "$out/lib/osu-lazer"
> +
> +      cp osu.iOS/Info.plist "$OSU_CONTENTS/Info.plist"

i suspect there are some keys in the iOS Info.plist breaking the input (only cursor works with touchpad, I dont have a mouse to test), the keyboard events and tablet events are not registering at all while the osu-lazer-bin works just fine
