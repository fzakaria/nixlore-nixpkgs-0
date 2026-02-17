From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Tue, 17 Feb 2026 19:32:43 +0000
Message-ID: <438033.rc2818722235@nixpkgs.nixlore.dev>
In-Reply-To: <438033.patch.c1b73e154102@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev> <438033.patch.c1b73e154102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#discussion_r2818722235
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
> @@ -64,6 +93,17 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      substituteInPlace modules/audio_device/linux/pulseaudiosymboltable_linux.cc \
>        --replace-fail "libpulse.so.0" "${pulseaudio}/lib/libpulse.so.0"
> +  ''
> +  + lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace build/config/clang/BUILD.gn \
> +      --replace-fail '_clang_lib_dir = "$clang_base_path/lib/clang/$clang_version/lib"' '_clang_lib_dir = "${llvmPackages.compiler-rt}/lib"'

NIT: it's a bit too long for my taste
```suggestion
      --replace-fail '_clang_lib_dir = "$clang_base_path/lib/clang/$clang_version/lib"' \
                     '_clang_lib_dir = "${llvmPackages.compiler-rt}/lib"'
```
