From: "1emank" <1emank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tuxguitar
Date: Sun, 15 Mar 2026 16:18:17 +0000
Message-ID: <462058.c4063314769@nixpkgs.nixlore.dev>
In-Reply-To: <462058@nixpkgs.nixlore.dev>
References: <462058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462058#issuecomment-4063314769
X-GitHub-Login: 1emank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same problem happens when it is installed through `environment.systemPackages` in `/etc/nixos/configuration.nix`. And the problem seems to be related to gtk and swt, just like in the OP.

    Output before error
```
Running phase: buildPhase
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash gtk3
./build.sh -gtk3 install
Cairo found, compiling SWT support for the cairo graphics library.
jni.h found
libjawt.so found, the SWT/AWT integration library will be compiled.
Building SWT/GTK+ for Architectures: linux x86_64
Building GTK3 bindings:
make[1]: Entering directory '/build/source/library'
gcc -O -Wall -fPIC -DSWT_VERSION=4967r8   -DLINUX -DGTK -I/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10/include -I/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10/include/linux -DJNI64 -Werror -c swt.c
gcc -O -Wall -fPIC -DSWT_VERSION=4967r8   -DLINUX -DGTK -I/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10/include -I/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10/include/linux -DJNI64 -Werror   -c -o c.o c.c
gcc -O -Wall -fPIC -DSWT_VERSION=4967r8   -DLINUX -DGTK -I/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10/include -I/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10/include/linux -DJNI64 -Werror   -c -o c_stats.o c_stats.c
gcc -O -Wall -fPIC -DSWT_VERSION=4967r8   -DLINUX -DGTK -I/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10/include -I/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10/include/linux -DJNI64 -Werror `pkg-config --cflags gtk+-3.0 gtk+-unix-print-3.0` -DUSE_ASSEMBLER -c callback.c
gcc -shared -fPIC  -s -o libswt-gtk-4967r8.so swt.o c.o c_stats.o callback.o
gcc -O -Wall -fPIC -DSWT_VERSION=4967r8   -DLINUX -DGTK -I/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10/include -I/nix/store/65qpdkc33j5wqzxvz8c23zhgms8hl35y-openjdk-21.0.9+10/include/linux -DJNI64 -Werror `pkg-config --cflags gtk+-3.0 gtk+-unix-print-3.0` -c os.c
```
    Error output
```
os.c: In function 'Java_org_eclipse_swt_internal_gtk_GDK_gdk_1pixbuf_1animation_1get_1static_1image':
os.c:1503:9: error: 'gdk_pixbuf_animation_get_static_image' is deprecated [-Werror=deprecated-declarations]
 1503 |         rc = (jlong)gdk_pixbuf_animation_get_static_image((GdkPixbufAnimation *)arg0);
      |         ^~
In file included from /nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf.h:36,
                 from /nix/store/r9qybwam7v4sj4b6jyavb7dm97hhprm9-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdkpixbuf.h:33,
                 from /nix/store/r9qybwam7v4sj4b6jyavb7dm97hhprm9-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdkcairo.h:29,
                 from /nix/store/r9qybwam7v4sj4b6jyavb7dm97hhprm9-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdk.h:33,
                 from /nix/store/r9qybwam7v4sj4b6jyavb7dm97hhprm9-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from os.h:30,
                 from os_structs.h:19,
                 from os.c:20:
/nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf-animation.h:93:21: note: declared here
   93 | GdkPixbuf          *gdk_pixbuf_animation_get_static_image (GdkPixbufAnimation *animation);
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
os.c: In function 'Java_org_eclipse_swt_internal_gtk_GDK_gdk_1pixbuf_1animation_1is_1static_1image':
os.c:1515:9: error: 'gdk_pixbuf_animation_is_static_image' is deprecated [-Werror=deprecated-declarations]
 1515 |         rc = (jboolean)gdk_pixbuf_animation_is_static_image((GdkPixbufAnimation *)arg0);
      |         ^~
/nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf-animation.h:91:21: note: declared here
   91 | gboolean            gdk_pixbuf_animation_is_static_image  (GdkPixbufAnimation *animation);
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
os.c: In function 'Java_org_eclipse_swt_internal_gtk_GDK_gdk_1pixbuf_1animation_1iter_1get_1delay_1time':
os.c:1541:9: error: 'gdk_pixbuf_animation_iter_get_delay_time' is deprecated [-Werror=deprecated-declarations]
 1541 |         rc = (jint)gdk_pixbuf_animation_iter_get_delay_time((GdkPixbufAnimationIter *)arg0);
      |         ^~
/nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf-animation.h:104:25: note: declared here
  104 | int                     gdk_pixbuf_animation_iter_get_delay_time             (GdkPixbufAnimationIter *iter);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
os.c: In function 'Java_org_eclipse_swt_internal_gtk_GDK_gdk_1pixbuf_1animation_1iter_1get_1pixbuf':
os.c:1553:9: error: 'gdk_pixbuf_animation_iter_get_pixbuf' is deprecated [-Werror=deprecated-declarations]
 1553 |         rc = (jlong)gdk_pixbuf_animation_iter_get_pixbuf((GdkPixbufAnimationIter *)arg0);
      |         ^~
/nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf-animation.h:106:25: note: declared here
  106 | GdkPixbuf              *gdk_pixbuf_animation_iter_get_pixbuf                 (GdkPixbufAnimationIter *iter);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
os.c: In function 'Java_org_eclipse_swt_internal_gtk_GDK_gdk_1pixbuf_1loader_1get_1animation':
os.c:1759:9: error: 'gdk_pixbuf_loader_get_animation' is deprecated [-Werror=deprecated-declarations]
 1759 |         rc = (jlong)gdk_pixbuf_loader_get_animation((GdkPixbufLoader *)arg0);
      |         ^~
In file included from /nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf.h:39:
/nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/include/gdk-pixbuf-2.0/gdk-pixbuf/gdk-pixbuf-loader.h:102:22: note: declared here
  102 | GdkPixbufAnimation * gdk_pixbuf_loader_get_animation (GdkPixbufLoader *loader);
      |                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[1]: *** [make_linux.mak:144: os.o] Error 1
make[1]: Leaving directory '/build/source/library'
*** GTK3 Build failed, aborting further actions..
make: *** [makefile:16: gtk3] Error 2
error: Cannot build '/nix/store/d92haxzspygk5xr97yq4020m5w3dxs2w-swt-4.34.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/0x0lwdl0n631d1qphynnn0i8z5clvrhy-swt-4.34
error: Cannot build '/nix/store/flc3p3pyf4glapbazmxa40q6al6i8hff-tuxguitar-1.6.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cm8y26wvv0kk43km7rlnfkkknfl01vdg-tuxguitar-1.6.6
error: Cannot build '/nix/store/8p46px4vybmmkkc9paj173zp17rx314h-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vafb7xilsaz6xdxgpqnm6xb547v8riyg-system-path
error: Cannot build '/nix/store/73bxndik6s6qr2d7dbkc02zgmifdspr4-nixos-system-carlos-pccom-25.11.1335.09eb77e94fa2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qn590x1ml3mhy4lbpxcjji5rj7ql9h3g-nixos-system-carlos-pccom-25.11.1335.09eb77e94fa2
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
