From: "blutch112" <blutch112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: 8.1.4087.75 -> 8.2.4133.47
Date: Fri, 11 Sep 2026 17:01:11 +0000
Message-ID: <561963.rc3991530983@nixpkgs.nixlore.dev>
In-Reply-To: <561963.rc3985211947@nixpkgs.nixlore.dev>
References: <561963@nixpkgs.nixlore.dev> <561963.rc3985211947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561963#discussion_r3991530983
X-GitHub-Login: blutch112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
> @@ -173,7 +173,7 @@ stdenv.mkDerivation rec {
>          opt/vivaldi/$f
>      done
>  
> -    for f in libGLESv2.so libqt5_shim.so libqt6_shim.so; do
> +    for f in libqt5_shim.so libqt6_shim.so; do

Good catch, thank you! I removed the whole `patchelf --set-rpath` loop for `libqt5_shim.so`/`libqt6_shim.so` in a follow-up commit.

I verified this doesn't break anything: I extracted the `LD_LIBRARY_PATH` set by `wrapProgram` on the built `vivaldi` wrapper (it does contain `$out/opt/vivaldi`) and confirmed via `ldd` that `libqt6_shim.so` resolves all its Qt6 dependencies (`libQt6Core`, `libQt6Gui`, `libQt6Widgets`, `libQt6DBus`) correctly through `LD_LIBRARY_PATH` alone, with no rpath set on the library itself. I also built and ran vivaldi successfully with the change applied.
