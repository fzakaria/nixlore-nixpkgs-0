From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_8{,-headless,-full}: init at 8.0
Date: Fri, 22 Aug 2025 22:12:37 +0000
Message-ID: <435958.rc2294838096@nixpkgs.nixlore.dev>
In-Reply-To: <435958.patch.ded0cc94eefe@nixpkgs.nixlore.dev>
References: <435958@nixpkgs.nixlore.dev> <435958.patch.ded0cc94eefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435958#discussion_r2294838096
X-GitHub-Login: jopejoe1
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

Swapping the order of this list makes it so that all ffmpeg versions need to rebuild.
