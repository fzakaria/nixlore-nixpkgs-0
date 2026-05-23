From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: add cmake flag to not build shared libs
Date: Sat, 23 May 2026 00:06:46 +0000
Message-ID: <518285.rc3291682846@nixpkgs.nixlore.dev>
In-Reply-To: <518285.rc3232040857@nixpkgs.nixlore.dev>
References: <518285@nixpkgs.nixlore.dev> <518285.rc3232040857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518285#discussion_r3291682846
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
> @@ -157,6 +157,9 @@ stdenv.mkDerivation (finalAttrs: {
>      install -D ${./99-ds3-controllers.rules} $out/etc/udev/rules.d/99-ds3-controllers.rules
>      install -D ${./99-ds4-controllers.rules} $out/etc/udev/rules.d/99-ds4-controllers.rules
>      install -D ${./99-dualsense-controllers.rules} $out/etc/udev/rules.d/99-dualsense-controllers.rules
> +    mkdir $out/lib
> +    cp 3rdparty/fusion/fusion/Fusion/libFusion.so $out/lib
> +    cp 3rdparty/wolfssl/wolfssl/libwolfssl.so* $out/lib

Good idea. This builds and doesn't fail on load looking for the libs.
