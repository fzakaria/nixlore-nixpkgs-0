From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcu: init at 1.1.119
Date: Wed, 23 Jul 2025 08:24:33 +0000
Message-ID: <427032.rc2224794120@nixpkgs.nixlore.dev>
In-Reply-To: <427032.rc2221378960@nixpkgs.nixlore.dev>
References: <427032@nixpkgs.nixlore.dev> <427032.rc2221378960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427032#discussion_r2224794120
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
> @@ -90,6 +90,10 @@ stdenv.mkDerivation {
>        cp -r doc/html "$out/share/doc/libftdi1/"
>      '';
>  
> +  preFixup = ''
> +    substituteInPlace $out/lib/pkgconfig/libftdi1.pc --replace-fail "libdir=${placeholder "out"}/${placeholder "out"}/lib" "libdir=${placeholder "out"}/lib"
> +  '';
> +

https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html documents that the variables support relative and absolute paths. Nixpkgs relies on the latter. The upstream fix should be (untested):

```patch
-set(libdir ${CMAKE_INSTALL_PREFIX}/${CMAKE_INSTALL_LIBDIR})
+set(libdir ${CMAKE_INSTALL_FULL_LIBDIR})
```

Hm, it seems that the cmake docs changed between 3.x and 4.x so that they now added the following detail about CMAKE_INSTALL_FULL_*:

> These variables shouldn't be used in [install()](https://cmake.org/cmake/help/v4.0/command/install.html#command:install) commands as they do not work with the cmake --install command's [--prefix](https://cmake.org/cmake/help/v4.0/manual/cmake.1.html#cmdoption-cmake--install-0) option, or with the [cpack](https://cmake.org/cmake/help/v4.0/manual/cpack.1.html#manual:cpack(1)) installer generators.

Not sure what to do about that.
