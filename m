From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qgis: 3.44.7 -> 4.0.0
Date: Thu, 09 Apr 2026 08:45:08 +0000
Message-ID: <505253.rc3056562575@nixpkgs.nixlore.dev>
In-Reply-To: <505253.rc3031828894@nixpkgs.nixlore.dev>
References: <505253@nixpkgs.nixlore.dev> <505253.rc3031828894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505253#discussion_r3056562575
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -178,10 +186,10 @@ mkDerivation rec {
> [...]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    "-DQGIS_MACAPP_BUNDLE=0" # Don't copy Qt into bundle; we fix paths in postFixup
> -    "-DSQLITE3_INCLUDE_DIR=${sqlite.dev}/include" # FindSqlite3.cmake incorrectly assumes framework
> +    "-DQGIS_MACAPP_BUNDLE=0"
> +    "-DSQLITE3_INCLUDE_DIR=${sqlite.dev}/include"
> +    "-DUSE_OPENCL=OFF"
>    ]
> -  ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"

I just checked and I don't see cmake complaining about `WITH_QTWEBENGINE` not existing in this project.
