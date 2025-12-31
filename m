From: "jakubrpawlowski" <jakubrpawlowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: fix segfault on Darwin by using CMake build
Date: Wed, 31 Dec 2025 15:43:35 +0000
Message-ID: <473153.rc2655570402@nixpkgs.nixlore.dev>
In-Reply-To: <473153.rc2653656991@nixpkgs.nixlore.dev>
References: <473153@nixpkgs.nixlore.dev> <473153.rc2653656991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473153#discussion_r2655570402
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
> @@ -59,28 +57,52 @@ stdenv.mkDerivation rec {
> [...]
> -      --replace "-Wl,-bundle" "-Wl,-dynamiclib"
> +  # CMake doesn't define install target for LÖVE, so install manually
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/lib
> +    cp love $out/bin/
> +    cp libliblove.* $out/lib/

😭 CMake produces different library names per platform: libliblove.dylib on Darwin (CMakeLists.txt sets the target name to liblove, then CMake adds the lib prefix) and liblove-11.5.so on Linux. I've updated the code to use platform-specific patterns to handle both correctly.
