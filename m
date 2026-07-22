From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: use stdenvNoCC and fix path for aarch64
Date: Wed, 22 Jul 2026 03:50:21 +0000
Message-ID: <544196.rc3627332034@nixpkgs.nixlore.dev>
In-Reply-To: <544196.rc3624409986@nixpkgs.nixlore.dev>
References: <544196@nixpkgs.nixlore.dev> <544196.rc3624409986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544196#discussion_r3627332034
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
> @@ -20,22 +20,31 @@ let
> [...]
>      unsquashfs -dest . $src
>    '';
>  
> -  installPhase = ''
> -    install -vD chromium-ffmpeg-git-${finalAttrs.version}/chromium-ffmpeg/libffmpeg.so $out/lib/libffmpeg.so
> -  '';
> +  # arm64 and x86_64 snaps may ship different ffmpeg versions.
> +  installPhase =

It's all documented in #544294

I'm fixing the update script, it should be ready and tested tomorrow. We'll be back to a single version (and the latest version) for both architectures.
