From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_8{,-headless,-full}: init at 8.0
Date: Sat, 23 Aug 2025 14:18:08 +0000
Message-ID: <435958.rc2296098219@nixpkgs.nixlore.dev>
In-Reply-To: <435958.rc2294838096@nixpkgs.nixlore.dev>
References: <435958@nixpkgs.nixlore.dev> <435958.rc2294838096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435958#discussion_r2296098219
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -568,9 +575,12 @@ stdenv.mkDerivation (
>        # Ffmpeg > 4 doesn't know about the flag anymore
>        (enableFeature buildAvresample "avresample")
>      ]
> +    ++ optionals (lib.versionOlder version "8.0") [
> +      # FFMpeg > 8 doesn't know about the flag anymore
> +      (enableFeature (buildPostproc && withGPL) "postproc")

How would I make it so that this doesn't rebuild previous versions? Use `versionAtLeast` instead?
