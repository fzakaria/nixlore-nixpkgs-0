From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Thu, 01 Jan 2026 11:48:57 +0000
Message-ID: <475728.rc2656302044@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2656011564@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2656011564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2656302044
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +    xorg.libXi
> +    xorg.libXrandr
> +    wayland
> +    dbus
> +    cairo
> +  ];
> +
> +  dontConfigure = true;

The base repo doesn't have a `CMakeLists.txt` and it's prefered way is to use the `install.sh` so I had to adapt it to work with NixOS. This is also the reason why I'm downloading raw blobs and archived repos. I have to disable this so it doesn't try to do it automatically and then manually do it the Nix way.

Here is the error log if you see a nicer way:

``` 
error: Cannot build '/nix/store/yb1n81cq4x0n5nif857lrjj09mrph95x-pince-0.4.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5
       Last 17 log lines:
       > Running phase: qtPreHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2psrrz9kcggs880ssgqwsfv96fz0wc2q-source
       > source root is source
       > Running phase: patchPhase
       > substituteStream() in derivation pince-0.4.5: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file './libpince/typedefs.py')
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5/share/doc/pince -DCMAKE_INSTALL_INFODIR=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5/include -DCMAKE_INSTALL_SBINDIR=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5/lib -DCMAKE_STRIP=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/zg07n44zrbw4rzihdcf92666b9ywqamx-pince-0.4.5 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/1hfck28lfq5whh918smx90ma6sinl7hn-qttools-6.10.1 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/1hfck28lfq5whh918smx90ma6sinl7hn-qttools-6.10.1 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/1hfck28lfq5whh918smx90ma6sinl7hn-qttools-6.10.1
       > CMake Warning:
       >   Ignoring extra path from command line:
       >
       >    ".."
       >
       > 
       > CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
       > Specify --help for usage, or press the help button on the CMake GUI.
       For full logs, run:
         nix log /nix/store/yb1n81cq4x0n5nif857lrjj09mrph95x-pince-0.4.5.drv

```
