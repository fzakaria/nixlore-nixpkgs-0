From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sun, 31 May 2026 10:20:03 +0000
Message-ID: <461881.rc3330046882@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3329950616@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3329950616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3330046882
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      ++ additionalBinaries;
> +    in
> +    [
> +      "--prefix POLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}:${mangohud}/lib/mangohud"
> +      "--prefix PATH : ${lib.makeBinPath runtimeBins}"

this is what we should be getting:
```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper '/nix/store/qh9yssrybkglvvf7k250n9ryl1lx6lky-polymc-unwrapped-7.0-unstable-2026-03-04/bin/polymc' \
    --prefix 'POLYMC_JAVA_PATHS' ':' '/nix/store/xrhf3v9017v3irpili57j1jxnk4wc710-openjdk-25.0.4+1/bin/java:/nix/store/v3n6jl0sxn64g97c5kxzriwj4fv6qnjh-openjdk-21.0.12+2/bin/java:/nix/store/glifx04kfvxkcfbi953siw3lazpc5m51-openjdk-17.0.20+2/bin/java:/nix/store/4wgr7m4i32dksq8ks601c4znn4aa7jmk-openjdk-8u502-b01/bin/java' \
    --set 'LD_LIBRARY_PATH' '/run/opengl-driver/lib:/nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib:/nix/store/l1im0bii1ld332kcgg0gr72k6xla2dq1-libxext-1.3.7/lib:/nix/store/ljxnc3sy590a8rzf59rvclkxg8h71qdf-libxcursor-1.2.3/lib:/nix/store/0kx9jb9qcvh9kg9qi8kxwxymbvbpykdj-libxrandr-1.5.5/lib:/nix/store/0vsyi3ll34n145g0n8nc8d4s4fs1f3kq-libxxf86vm-1.1.7/lib:/nix/store/7fnjx0b7a7f80055i43v9pwbx25lwh0v-libpulseaudio-17.0/lib:/nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib:/nix/store/qb5rf473aqg0505rq9ig39sl3hwnss4h-glfw-3.4/lib:/nix/store/psl06rbppwa0dfapjaljqlbfrw6np79x-openal-soft-1.24.3/lib:/nix/store/chqq8mpmpyfi9kgsngya71akv5xicn03-gcc-15.2.0-lib/lib:/nix/store/d6vnmfmcz5b299180issiaad4m96wh8k-vulkan-loader-1.4.341.0/lib:/nix/store/b89rbd2k8k3a8va6xkmh4nizgrpwv0y4-wayland-1.25.0/lib:/nix/store/05pzsrj4dmxlfwf8z70hp5vfgvfvfa54-systemd-minimal-libs-260.1/lib:/nix/store/mi8lmzjfkmcmiwhsir8z8v4fyihi1mwf-gamemode-1.8.2-lib/lib:/nix/store/hi6wx7z4z8v2c08wws4zz1g4dxpi6h9r-mangohud-0.8.3/lib/mangohud' \
    --prefix 'PATH' ':' '/nix/store/79jyxa0vx6lb7v3xw5jnvvp0pd73nx3y-xrandr-1.5.4/bin:/nix/store/vrq7lw83z69diw23m0m7d6ld5kwfp9q8-mesa-demos-9.0.0/bin' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/ip1kxiyrb3zhv27fwlmqbixb9bfkpdx4-qtbase-6.11.0-only-plugins-qml/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/6j374v0xv72xjzjlg52dgy9xzyrqxi9y-qtsvg-6.11.0/lib/qt-6/plugins' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/qt-6/plugins' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/0x7jcnb8rls5v0jrl17ji5zj3w99wbp2-qtdeclarative-6.11.0/lib/qt-6/qml' \
    --prefix 'QT_PLUGIN_PATH' ':' '/nix/store/fqfzc017d1x0n34k5i01sbal4196zhk6-qtwayland-6.11.0/lib/qt-6/plugins' \
    --prefix 'NIXPKGS_QT6_QML_IMPORT_PATH' ':' '/nix/store/fqfzc017d1x0n34k5i01sbal4196zhk6-qtwayland-6.11.0/lib/qt-6/qml'


# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```
