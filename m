From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frigate: set LIBAVFORMAT_VERSION_MAJOR
Date: Tue, 24 Feb 2026 22:08:31 +0000
Message-ID: <492023.rc2849788052@nixpkgs.nixlore.dev>
In-Reply-To: <492023.patch.f83cd5b0ac27@nixpkgs.nixlore.dev>
References: <492023@nixpkgs.nixlore.dev> <492023.patch.f83cd5b0ac27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492023#discussion_r2849788052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -699,6 +699,17 @@ in
> [...]
> +        # Extract libavformat version in the same way Docker scripts in frigate directory do. This
> +        # environment variable changes the flags given to `ffmpeg` improving compatibility.
> +        LIBAVFORMAT_VERSION_MAJOR = lib.strings.trim (
> +          builtins.readFile (
> +            pkgs.runCommandLocal "libavformat-major-version" { } ''
> +              ${cfg.settings.ffmpeg.path}/bin/ffmpeg -version 2>&1 \
> +                | sed -n 's/.*libavformat[[:space:]]*\([0-9]*\).*/\1/p' \
> +                | head -1 > $out

Why are we diverging from what upstream does?
