From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.qtwebengine: fix on darwin, cleanup
Date: Mon, 27 Jul 2026 01:14:10 +0000
Message-ID: <538261.rc3653891827@nixpkgs.nixlore.dev>
In-Reply-To: <538261.patch.0bcbde019a58@nixpkgs.nixlore.dev>
References: <538261@nixpkgs.nixlore.dev> <538261.patch.0bcbde019a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538261#discussion_r3653891827
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
> @@ -119,77 +118,97 @@ qtModule {
> [...]
> -  ''
> -  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    substituteInPlace cmake/QtToolchainHelpers.cmake \
> -      --replace-fail "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
> -  '';
> +    + ''
> +      substituteInPlace src/3rdparty/chromium/third_party/angle/src/libANGLE/renderer/metal/metal_backend.gni \
> +        --replace-fail 'angle_has_build && !is_ios && target_os == host_os' "false"

I had to do this to pass the configure phase:

```
    substituteInPlace configure.cmake \
      --replace-fail 'qt_webengine_check_for_metal_toolchain()' 'set(TEST_metal_toolchain TRUE)'
```

otherwise...

```
-- Checking for Metal Toolchain
-- Configure checks for qtwebengine failed:
 * Build requires Metal Toolchain to be installed via
   'xcodebuild -downloadComponent MetalToolchain'

WARNING: QtWebEngine won't be built.
```
