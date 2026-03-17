From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Tue, 17 Mar 2026 08:48:13 +0000
Message-ID: <499992.rc2945229003@nixpkgs.nixlore.dev>
In-Reply-To: <499992.rc2942152715@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev> <499992.rc2942152715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#discussion_r2945229003
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anki-audio/default.nix b/pkgs/development/python-modules/anki-audio/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  preBuild =
> +    let
> +      archDir = if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64";
> +    in
> +    ''
> +      mkdir -p mac/${archDir}/dist/audio/Resources
> +      cp ${mpv-unwrapped}/bin/mpv mac/${archDir}/dist/audio/Resources/
> +      cp ${lame}/bin/lame mac/${archDir}/dist/audio/Resources/

I agree with the choice of mpv-unwrapped fwiw.

`anki` is using `mpv` as an internal implementation detail of how it plays video and audio on cards.

The `mpv` package is the user-facing thing which includes things like user keyboard configs, scripts, and [`yt-dlp`](https://github.com/NixOS/nixpkgs/blob/15975bacdbf246812a9cc1dd1af2ead73ef3fb61/pkgs/by-name/mp/mpv/package.nix#L10) by default.

anki doesn't need nor want user scripts, it's invoking it programmatically without the need for additional dependencies, so `mpv-unwrapped` is more likely to fit what it wants.

Upstream anki packages its own `mpv` with fairly minimal features, fwiw, so any given anki deck shouldn't be relying on any user-configured mpv scripts or such, since if it did the deck wouldn't be portable to the upstream `anki` distribution.
