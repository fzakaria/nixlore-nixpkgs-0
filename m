From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch from --replace to --replace-fail
Date: Thu, 02 Oct 2025 21:23:58 +0000
Message-ID: <448078.rc2400102480@nixpkgs.nixlore.dev>
In-Reply-To: <448078.patch.b88bb726ced7@nixpkgs.nixlore.dev>
References: <448078@nixpkgs.nixlore.dev> <448078.patch.b88bb726ced7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448078#discussion_r2400102480
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/7.nix b/pkgs/applications/audio/ardour/7.nix
> @@ -108,8 +108,8 @@ stdenv.mkDerivation rec {
>      sed 's|/usr/include/libintl.h|${glibc.dev}/include/libintl.h|' -i wscript
>      patchShebangs ./tools/
>      substituteInPlace libs/ardour/video_tools_paths.cc \
> -      --replace 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${ffmpeg}/bin/ffmpeg");' \
> -      --replace 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'
> +      --replace-fail 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${ffmpeg}/bin/ffmpeg");' \
> +      --replace-fail 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'

Maybe could use a `lib.getExe ffmpeg` here?
