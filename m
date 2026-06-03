From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Wed, 03 Jun 2026 20:38:24 +0000
Message-ID: <521962.rc3351750876@nixpkgs.nixlore.dev>
In-Reply-To: <521962.rc3351497608@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev> <521962.rc3351497608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3351750876
X-GitHub-Login: philocalyst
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

See in below comment, but info.plist really isn't going to effect this, and if it did, it should be in the opposite direction (plist files were invented for desktop, it would be repititive to have there be a key to declare a desktop app needs keyboard access)
