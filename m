From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.qtwebengine: fix on darwin, cleanup
Date: Sun, 26 Jul 2026 17:48:52 +0000
Message-ID: <538261.rc3653068360@nixpkgs.nixlore.dev>
In-Reply-To: <538261.patch.0bcbde019a58@nixpkgs.nixlore.dev>
References: <538261@nixpkgs.nixlore.dev> <538261.patch.0bcbde019a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538261#discussion_r3653068360
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
> @@ -119,77 +118,97 @@ qtModule {
> [...]
>    ++ lib.optionals enableProprietaryCodecs [
> -    "-DQT_FEATURE_webengine_proprietary_codecs=ON"
> +    (lib.cmakeBool "-DQT_FEATURE_webengine_proprietary_codecs" true)
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    "-DCMAKE_OSX_DEPLOYMENT_TARGET=11.0" # Per Qt 6’s deployment target (why doesn’t the hook work?)
> +    # Per Qt 6’s deployment target (why doesn’t the hook work?)
> +    (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" "11.0")

Not sure what the comment means. I am able to build if I replace with `darwinMinVersionHook "13.0"` in build inputs.
