From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpi-imager: support aarch64-darwin
Date: Fri, 13 Mar 2026 23:00:13 +0000
Message-ID: <499700.rc2934128429@nixpkgs.nixlore.dev>
In-Reply-To: <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev> <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700#discussion_r2934128429
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
> @@ -92,17 +109,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.cmakeBool "GENERATE_TIMEZONES_FROM_IANA" false)
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
> +    (lib.cmakeFeature "CMAKE_C_COMPILER_AR" "${stdenv.cc.bintools.bintools}/bin/ar")
> +    (lib.cmakeFeature "CMAKE_C_COMPILER_RANLIB" "${stdenv.cc.bintools.bintools}/bin/ranlib")
> +    (lib.cmakeFeature "CMAKE_CXX_COMPILER_AR" "${stdenv.cc.bintools.bintools}/bin/ar")
> +    (lib.cmakeFeature "CMAKE_CXX_COMPILER_RANLIB" "${stdenv.cc.bintools.bintools}/bin/ranlib")

The CMake toolchain flags hardcode `…/bin/ar` and `…/bin/ranlib` and use `CMAKE_*_COMPILER_{AR,RANLIB}`. In nixpkgs, the common (and cross-friendly) pattern is to set `CMAKE_AR`/`CMAKE_RANLIB` using `lib.getBin stdenv.cc.bintools.bintools` and `${stdenv.cc.targetPrefix}` (see `pkgs/by-name/cm/cmake/package.nix:167-175`). Using the prefixed tool names avoids failures when the toolchain doesn’t provide unprefixed `ar`/`ranlib` and keeps cross-compilation working.
