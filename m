From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Fri, 26 Sep 2025 15:03:49 +0000
Message-ID: <446331.rc2382694621@nixpkgs.nixlore.dev>
In-Reply-To: <446331.rc2382349851@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev> <446331.rc2382349851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#discussion_r2382694621
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
> @@ -25,19 +25,26 @@
> [...]
>  
>    withDocs ? true,
>    doxygen,
>    graphviz,
>  
> +  withXorg ? stdenv.hostPlatform.isLinux,
> +
> +  withWayland ? stdenv.hostPlatform.isLinux && withCairo,

> fltk14 compiles fine with only Wayland

It broke for me. It configured just fine, and then broke somewhere in the compilation because wayland includes cairo headers:
```
fltk> In file included from /build/source/src/drivers/Wayland/Fl_Wayland_Graphics_Driver.H:25,
fltk>                  from /build/source/src/drivers/Wayland/Fl_Wayland_Window_Driver.H:28,
fltk>                  from /build/source/src/drivers/Wayland/Fl_Wayland_Screen_Driver.cxx:18:
fltk> /build/source/src/drivers/Wayland/../Cairo/Fl_Cairo_Graphics_Driver.H:25:10: fatal error: cairo/cairo.h: No such file or directory
fltk>    25 | #include <cairo/cairo.h>
fltk>       |          ^~~~~~~~~~~~~~~
fltk> compilation terminated.
fltk> make[2]: *** [src/CMakeFiles/fltk.dir/build.make:2337: src/CMakeFiles/fltk.dir/drivers/Wayland/Fl_Wayland_Screen_Driver.cxx.o] Error 1
fltk> make[2]: *** Waiting for unfinished jobs....
fltk> In file included from /build/source/src/drivers/Wayland/Fl_Wayland_Graphics_Driver.H:25,
fltk>                  from /build/source/src/drivers/Wayland/Fl_Wayland_Graphics_Driver.cxx:17:
fltk> /build/source/src/drivers/Wayland/../Cairo/Fl_Cairo_Graphics_Driver.H:25:10: fatal error: cairo/cairo.h: No such file or directory
fltk>    25 | #include <cairo/cairo.h>
fltk>       |          ^~~~~~~~~~~~~~~
fltk> compilation terminated.
fltk> make[2]: *** [src/CMakeFiles/fltk.dir/build.make:2379: src/CMakeFiles/fltk.dir/drivers/Wayland/Fl_Wayland_Graphics_Driver.cxx.o] Error 1
fltk> In file included from /build/source/src/drivers/Wayland/Fl_Wayland_Graphics_Driver.H:25,
fltk>                  from /build/source/src/drivers/Wayland/Fl_Wayland_Window_Driver.H:28,
fltk>                  from /build/source/src/drivers/Wayland/Fl_Wayland_Window_Driver.cxx:18:
fltk> /build/source/src/drivers/Wayland/../Cairo/Fl_Cairo_Graphics_Driver.H:25:10: fatal error: cairo/cairo.h: No such file or directory
fltk>    25 | #include <cairo/cairo.h>
fltk>       |          ^~~~~~~~~~~~~~~
fltk> compilation terminated.
fltk> make[2]: *** [src/CMakeFiles/fltk.dir/build.make:2351: src/CMakeFiles/fltk.dir/drivers/Wayland/Fl_Wayland_Window_Driver.cxx.o] Error 1
fltk> In file included from /build/source/src/drivers/Wayland/Fl_Wayland_Graphics_Driver.H:25,
fltk>                  from /build/source/src/drivers/Wayland/Fl_Wayland_Copy_Surface_Driver.cxx:19:
fltk> /build/source/src/drivers/Wayland/../Cairo/Fl_Cairo_Graphics_Driver.H:25:10: fatal error: cairo/cairo.h: No such file or directory
fltk>    25 | #include <cairo/cairo.h>
fltk>       |          ^~~~~~~~~~~~~~~
fltk> compilation terminated.
fltk> make[2]: *** [src/CMakeFiles/fltk.dir/build.make:2393: src/CMakeFiles/fltk.dir/drivers/Wayland/Fl_Wayland_Copy_Surface_Driver.cxx.o] Error 1
fltk> make[1]: *** [CMakeFiles/Makefile2:304: src/CMakeFiles/fltk-shared.dir/all] Error 2
fltk> make[1]: *** Waiting for unfinished jobs....
fltk> make[1]: *** [CMakeFiles/Makefile2:208: src/CMakeFiles/fltk.dir/all] Error 2
fltk> make: *** [Makefile:136: all] Error 2
```
