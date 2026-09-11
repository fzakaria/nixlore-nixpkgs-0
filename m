From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vivaldi: 8.1.4087.75 -> 8.2.4133.47
Date: Fri, 11 Sep 2026 01:46:55 +0000
Message-ID: <561963.rc3985211947@nixpkgs.nixlore.dev>
In-Reply-To: <561963.patch.4495d4bf33f0@nixpkgs.nixlore.dev>
References: <561963@nixpkgs.nixlore.dev> <561963.patch.4495d4bf33f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561963#discussion_r3985211947
X-GitHub-Login: wineee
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

I previously discovered that Vivaldi's rpath was set incorrectly （https://github.com/NixOS/nixpkgs/pull/542467
）. Actually, this code shouldn't be needed anymore; the directory `$out/opt/vivaldi` is already in the rpath.
