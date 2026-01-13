From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Tue, 13 Jan 2026 19:59:10 +0000
Message-ID: <473846.c3746308784@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3746308784
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've manually run `nix build .#<package_name>` on the current master commit (7578391c2fcb742e0c982bf866ca2a2248236fab) for each failed package listed by the script and they all fail (my architecture is `x86_64-linux`), so I would say that they should be classified as false positives.
```
 nix build .#php82Packages.php-codesniffer
error: Cannot build '/nix/store/vc8al7gzbdk6hridk14hq8j5x0p9q00b-php-codesniffer-4.0.0.drv'.
       Reason: builder failed with exit code 100.
       Output paths:
         /nix/store/019rrmj2xr8vsdx01z454zjz3rh79b20-php-codesniffer-4.0.0
       Last 25 log lines:
       > unpacking source archive /nix/store/dsvxx3q7ja0sg67vjf2lglrp1hpmpid3-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: composerInstallConfigureHook
       > Setting COMPOSER_ROOT_VERSION to 4.0.0
       > Finished phase: composerInstallConfigureHook
       > Running phase: buildPhase
       > Running phase: composerInstallBuildHook
       > Setting some required environment variables for Composer...
       > Restoring Composer vendor directory to 'vendor'...
       > Generating optimized autoloader and restoring 'bin' directory...
       > No composer.lock file present. Updating dependencies to latest instead of installing from lock file. See https://getcomposer.org/install for more information.
       > Loading composer repositories with package information
       > Cannot create cache directory /homeless-shelter/.cache/composer/repo/https---repo.packagist.org/, or directory is not writable. Proceeding without cache. See also cache-read-only config if your filesystem is read-only.
       >
       > In HttpDownloader.php line 329:
       >                                                                                
       >   Network disabled, request canceled: https://repo.packagist.org/packages.jso  
       >   n                                                                            
       >                                                                                
       >
       > install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [<packages>...]
       >
       For full logs, run:
         nix log /nix/store/vc8al7gzbdk6hridk14hq8j5x0p9q00b-php-codesniffer-4.0.0.drv

 nix build .#php83Packages.php-codesniffer
error: Cannot build '/nix/store/kyxsx3zx21mwmh4fcs4xyfkhazm5gxfp-php-codesniffer-4.0.0.drv'.
       Reason: builder failed with exit code 100.
       Output paths:
         /nix/store/237rx3m215z4pkncrmmhxgsprh7b49d7-php-codesniffer-4.0.0
       Last 25 log lines:
       > unpacking source archive /nix/store/dsvxx3q7ja0sg67vjf2lglrp1hpmpid3-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: composerInstallConfigureHook
       > Setting COMPOSER_ROOT_VERSION to 4.0.0
       > Finished phase: composerInstallConfigureHook
       > Running phase: buildPhase
       > Running phase: composerInstallBuildHook
       > Setting some required environment variables for Composer...
       > Restoring Composer vendor directory to 'vendor'...
       > Generating optimized autoloader and restoring 'bin' directory...
       > No composer.lock file present. Updating dependencies to latest instead of installing from lock file. See https://getcomposer.org/install for more information.
       > Loading composer repositories with package information
       > Cannot create cache directory /homeless-shelter/.cache/composer/repo/https---repo.packagist.org/, or directory is not writable. Proceeding without cache. See also cache-read-only config if your filesystem is read-only.
       >
       > In HttpDownloader.php line 329:
       >                                                                                
       >   Network disabled, request canceled: https://repo.packagist.org/packages.jso  
       >   n                                                                            
       >                                                                                
       >
       > install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [<packages>...]
       >
       For full logs, run:
         nix log /nix/store/kyxsx3zx21mwmh4fcs4xyfkhazm5gxfp-php-codesniffer-4.0.0.drv

 nix build .#xine-ui
error: Cannot build '/nix/store/fbzj79cd54jpqmy1vgilzadzl355151y-xine-ui-0.99.14-unstable-2024-08-26.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/2qxi21siwdv30k5gsa69k6gh7gkdzglx-xine-ui-0.99.14-unstable-2024-08-26-dev
         /nix/store/kxwfjyrjx92gdnkr6m7m79ah2pb129g5-xine-ui-0.99.14-unstable-2024-08-26-man
         /nix/store/ry7r9g8x4hx8h6ws1g3rrm5c0ynjyy5q-xine-ui-0.99.14-unstable-2024-08-26-lib
         /nix/store/wrj4dn18dkgz3k8i1smb2h4nxfpzg1pp-xine-ui-0.99.14-unstable-2024-08-26
       Last 25 log lines:
       > make[3]: Leaving directory '/build/hg-archive/src/dfb'
       > Making all in fb
       > make[3]: Entering directory '/build/hg-archive/src/fb'
       >   CC       main.o
       >   CC       actions.o
       >   CC       keys.o
       >   CC       options.o
       > In file included from /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/getopt_posix.h:27,
       >                  from /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/unistd.h:903,
       >                  from main.h:28,
       >                  from options.c:34:
       > /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/getopt_core.h:91:12: error: conflicting types for 'getopt'; have 'int(int,  char * const*, const char *)'
       >    91 | extern int getopt (int ___argc, char *const *___argv, const char *__shortopts)
       >       |            ^~~~~~
       > In file included from options.c:29:
       > ../../src/common/getopt.h:136:12: note: previous declaration of 'getopt' with type 'int(void)'
       >   136 | extern int getopt ();
       >       |            ^~~~~~
       > make[3]: *** [Makefile:502: options.o] Error 1
       > make[3]: Leaving directory '/build/hg-archive/src/fb'
       > make[2]: *** [Makefile:431: all-recursive] Error 1
       > make[2]: Leaving directory '/build/hg-archive/src'
       > make[1]: *** [Makefile:502: all-recursive] Error 1
       > make[1]: Leaving directory '/build/hg-archive'
       > make: *** [Makefile:443: all] Error 2
       For full logs, run:
         nix log /nix/store/fbzj79cd54jpqmy1vgilzadzl355151y-xine-ui-0.99.14-unstable-2024-08-26.drv

 nix build .#apbs
error: Cannot build '/nix/store/r2hvvkgixkznwfy3zj4cxvgap374yzcy-fetk-1.9.3.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/9w28m2g6njsb9q3bl9z0zhdabixi0183-fetk-1.9.3
       Last 25 log lines:
       > [ 70%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/rsne.c.o
       > [ 70%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/sfe.c.o
       > [ 71%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/rsfe.c.o
       > [ 72%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/sue.c.o
       > [ 72%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/rsli.c.o
       > [ 72%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/typesize.c.o
       > [ 72%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/uio.c.o
       > [ 72%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/wrtfmt.c.o
       > [ 72%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/util.c.o
       > [ 73%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/wref.c.o
       > [ 73%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/wsfe.c.o
       > [ 74%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/wsne.c.o
       > [ 74%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/wsle.c.o
       > [ 74%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/xwsne.c.o
       > [ 74%] Building C object punc/src/vf2c/CMakeFiles/vf2c.dir/main.c.o
       > /build/source/punc/src/vf2c/main.c:115:1: warning: return type defaults to 'int' [-Wimplicit-int]
       >   115 | main(int argc, char **argv)
       >       | ^~~~
       > [ 75%] Linking C static library libvf2c.a
       > [ 75%] Built target vf2c
       > [ 76%] Linking C static library libmaloc.a
       > [ 76%] Built target maloc
       > [ 76%] Linking C static library libpmg.a
       > [ 76%] Built target pmg
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
         nix log /nix/store/r2hvvkgixkznwfy3zj4cxvgap374yzcy-fetk-1.9.3.drv
error: Cannot build '/nix/store/rhdnag1v7w76rzsl33frwd9lz7j57gf7-apbs-3.4.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kbp13nq43ry5vchjnd05k7aybpas43z8-apbs-3.4.1

 nix build .#rpcemu
error: Cannot build '/nix/store/2zqb932gdp670x2wm7cpa7wfqi3bxli2-rpcemu-0.9.5.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/3mqwahl6b0vc8kvihwaqnrcgjhf9a4xi-rpcemu-0.9.5
       Last 25 log lines:
       >       |                                 ^~~~
       > gcc -c -pipe -Werror=switch -fno-common -O2 -Wall -Wextra -D_REENTRANT -fPIC -DCONFIG_SLIRP -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I.. -I/nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/1ppw5nf0cwxzdhvjl5hjibj2g0kkhw3p-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/include/QtGui -I/nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/include/QtCore -Irelease -I/nix/store/yydc0n1z5ag31x2vqv05n8iz498nvlm2-libglvnd-1.7.0-dev/include -I/nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/mkspecs/linux-g++ -o release/fpa.o ../fpa.c
       > gcc -c -pipe -Werror=switch -fno-common -O2 -Wall -Wextra -D_REENTRANT -fPIC -DCONFIG_SLIRP -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I.. -I/nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/1ppw5nf0cwxzdhvjl5hjibj2g0kkhw3p-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/include/QtGui -I/nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/include/QtCore -Irelease -I/nix/store/yydc0n1z5ag31x2vqv05n8iz498nvlm2-libglvnd-1.7.0-dev/include -I/nix/store/cm0w4zim0r53dmilrr5v5yas49801zq0-qtbase-5.15.18-dev/mkspecs/linux-g++ -o release/hostfs.o ../hostfs.c
       > ../hostfs.c:54:13: error: 'bool' cannot be defined via 'typedef'
       >    54 | typedef int bool;
       >       |             ^~~~
       > ../hostfs.c:54:13: note: 'bool' is a keyword with '-std=c23' onwards
       > ../hostfs.c:54:1: warning: useless type name in empty declaration
       >    54 | typedef int bool;
       >       | ^~~~~~~
       > ../hostfs.c: In function 'get_string':
       > ../hostfs.c:194:67: warning: unused parameter 'bufsize' [-Wunused-parameter]
       >   194 | get_string(ARMul_State *state, ARMword address, char *buf, size_t bufsize)
       >       |                                                            ~~~~~~~^~~~~~~
       > ../hostfs.c: In function 'path_construct':
       > ../hostfs.c:341:39: warning: unused parameter 'len' [-Wunused-parameter]
       >   341 |                char *new_path, size_t len, ARMword load, ARMword exec)
       >       |                                ~~~~~~~^~~
       > ../hostfs.c: In function 'hostfs_getbytes':
       > ../hostfs.c:853:3: warning: ignoring return value of 'fread' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   853 |   fread(buffer, 1, state->Reg[3], f);
       >       |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[1]: *** [Makefile.Release:627: release/hostfs.o] Error 1
       > make[1]: Leaving directory '/build/hg-archive/src/qt5'
       > make: *** [Makefile:42: release] Error 2
       For full logs, run:
         nix log /nix/store/2zqb932gdp670x2wm7cpa7wfqi3bxli2-rpcemu-0.9.5.drv

 nix build .#php84Packages.php-codesniffer
error: Cannot build '/nix/store/zznm5ww476q81w43bp0pz6kpivm33cvz-php-codesniffer-4.0.0.drv'.
       Reason: builder failed with exit code 100.
       Output paths:
         /nix/store/r4w1qdixi34444i0n9isr983zc3v3xxv-php-codesniffer-4.0.0
       Last 25 log lines:
       > unpacking source archive /nix/store/dsvxx3q7ja0sg67vjf2lglrp1hpmpid3-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: composerInstallConfigureHook
       > Setting COMPOSER_ROOT_VERSION to 4.0.0
       > Finished phase: composerInstallConfigureHook
       > Running phase: buildPhase
       > Running phase: composerInstallBuildHook
       > Setting some required environment variables for Composer...
       > Restoring Composer vendor directory to 'vendor'...
       > Generating optimized autoloader and restoring 'bin' directory...
       > No composer.lock file present. Updating dependencies to latest instead of installing from lock file. See https://getcomposer.org/install for more information.
       > Loading composer repositories with package information
       > Cannot create cache directory /homeless-shelter/.cache/composer/repo/https---repo.packagist.org/, or directory is not writable. Proceeding without cache. See also cache-read-only config if your filesystem is read-only.
       >
       > In HttpDownloader.php line 329:
       >                                                                                
       >   Network disabled, request canceled: https://repo.packagist.org/packages.jso  
       >   n                                                                            
       >                                                                                
       >
       > install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [<packages>...]
       >
       For full logs, run:
         nix log /nix/store/zznm5ww476q81w43bp0pz6kpivm33cvz-php-codesniffer-4.0.0.drv

 nix build .#brlcad
error: Cannot build '/nix/store/l135iyhzf9qn8sxil745qrkrdw8v7j46-brlcad-7.38.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/fwd18dsjg8rgd9bx477q14qs53d4kgrl-brlcad-7.38.2
       Last 25 log lines:
       >                  from /build/source/src/other/ext/assetimport/code/AssetLib/MDL/MDLMaterialLoader.cpp:51:
       > In destructor 'aiTexture::~aiTexture()',
       >     inlined from 'void Assimp::MDLImporter::SkipSkinLump_3DGS_MDL7(const unsigned char*, const unsigned char**, unsigned int, unsigned int, unsigned int)' at /build/source/src/other/ext/assetimport/code/AssetLib/MDL/MDLMaterialLoader.cpp:713:9:
       > /build/source/src/other/ext/assetimport/include/assimp/texture.h:212:18: error: 'void operator delete [](void*)' called on a pointer to an unallocated object '18446744073709551615' [-Werror=free-nonheap-object]
       >   212 |         delete[] pcData;
       >       |                  ^~~~~~
       > cc1plus: all warnings being treated as errors
       > make[5]: *** [code/CMakeFiles/assimp.dir/build.make:1521: code/CMakeFiles/assimp.dir/AssetLib/MDL/MDLMaterialLoader.cpp.o] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > make[4]: *** [CMakeFiles/Makefile2:194: code/CMakeFiles/assimp.dir/all] Error 2
       > make[3]: *** [Makefile:136: all] Error 2
       >
       > CMake Error at /build/source/build/src/other/ext/ASSETIMPORT_BLD-prefix/src/ASSETIMPORT_BLD-stamp/ASSETIMPORT_BLD-build-Release.cmake:47 (message):
       >   Stopping after outputting logs.
       >
       > 
       > make[2]: *** [src/other/ext/CMakeFiles/ASSETIMPORT_BLD.dir/build.make:86: src/other/ext/ASSETIMPORT_BLD-prefix/src/ASSETIMPORT_BLD-stamp/ASSETIMPORT_BLD-build] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:18576: src/other/ext/CMakeFiles/ASSETIMPORT_BLD.dir/all] Error 2
       > [ 11%] Built target openNURBS-obj
       > -- SQLITE3_BLD build command succeeded.  See also /build/source/build/src/other/ext/SQLITE3_BLD-prefix/src/SQLITE3_BLD-stamp/SQLITE3_BLD-build-*.log
       > [ 11%] Performing install step for 'SQLITE3_BLD'
       > -- SQLITE3_BLD install command succeeded.  See also /build/source/build/src/other/ext/SQLITE3_BLD-prefix/src/SQLITE3_BLD-stamp/SQLITE3_BLD-install-*.log
       > [ 11%] Completed 'SQLITE3_BLD'
       > [ 11%] Built target SQLITE3_BLD
       > make: *** [Makefile:156: all] Error 2
       For full logs, run:
         nix log /nix/store/l135iyhzf9qn8sxil745qrkrdw8v7j46-brlcad-7.38.2.drv

 nix build .#rootbar
error: Cannot build '/nix/store/7js6p1ygaqv5zvxrzggfi7mm9xgwv1m7-rootbar-unstable-2020-11-13.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7fw48fgqgr00ra3c9m2nr1hc0ck4x48m-rootbar-unstable-2020-11-13
       Last 25 log lines:
       > ../src/bar.c:64:13: note: 'nop' declared here
       >    64 | static void nop() {}
       >       |             ^~~
       > ../src/bar.c:491:34: error: assignment to 'void (*)(void *, struct zwlr_layer_surface_v1 *)' from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
       >   491 |         surface_listener->closed = nop;
       >       |                                  ^
       > ../src/bar.c:64:13: note: 'nop' declared here
       >    64 | static void nop() {}
       >       |             ^~~
       > [19/22] Compiling C object rootbar.p/plugins_image.c.o
       > ../plugins/image.c: In function 'image_watch':
       > ../plugins/image.c:61:17: warning: ignoring return value of 'read' declared with attribute 'warn_unused_result' [-Wunused-result]
       >    61 |                 read(fd, &event, sizeof(event));
       >       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > [20/22] Compiling C object rootbar.p/plugins_workspace.c.o
       > [21/22] Compiling C object rootbar.p/src_main.c.o
       > ../src/main.c: In function 'watch_css':
       > ../src/main.c:185:17: warning: ignoring return value of 'read' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   185 |                 read(fd, &event, sizeof(event));
       >       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../src/main.c: In function 'reload_css':
       > ../src/main.c:77:17: warning: ignoring return value of 'fread' declared with attribute 'warn_unused_result' [-Wunused-result]
       >    77 |                 fread(data, 1, size, file);
       >       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/7js6p1ygaqv5zvxrzggfi7mm9xgwv1m7-rootbar-unstable-2020-11-13.drv

 nix build .#cbconvert-gui
error: Cannot build '/nix/store/zyvqqaarwkdx2flkd63hfs1l9020bh8s-cbconvert-gui-1.1.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5542s4nxg9l3ly346bhskahlzmdx8k1c-cbconvert-gui-1.1.0
       Last 11 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/a0gph1qalvrfani4q9dmbjl8s2x1vlja-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage .
       > # github.com/gen2brain/go-fitz
       > vendor/github.com/gen2brain/go-fitz/fitz_cgo.go:543:103: cannot use _Ctype_int(len(buf)) (value of int32 type _Ctype_int) as _Ctype_size_t value in variable declaration
       For full logs, run:
         nix log /nix/store/zyvqqaarwkdx2flkd63hfs1l9020bh8s-cbconvert-gui-1.1.0.drv

 nix build .#kapacitor
error: Cannot build '/nix/store/znsrrlzkdvin6rfh6a7328jsf96rbay2-libflux-0.171.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/0wd8i5sdp2gdc9hksl3qzszlpb2w01p8-libflux-0.171.0
       Last 25 log lines:
       >    |                     the lifetime is elided here
       >    |
       >    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
       > help: use `'_` for type paths
       >    |
       > 63 |     pub fn iter_mut(&mut self) -> slice::IterMut<'_, T> {
       >    |                                                  +++
       >
       > error: hiding a lifetime that's elided elsewhere is confusing
       >   --> flux-core/src/map.rs:85:18
       >    |
       > 85 |     pub fn entry(&mut self, key: K) -> std::collections::hash_map::Entry<K, V> {
       >    |                  ^^^^^^^^^             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ the same lifetime is hidden here
       >    |                  |
       >    |                  the lifetime is elided here
       >    |
       >    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
       > help: use `'_` for type paths
       >    |
       > 85 |     pub fn entry(&mut self, key: K) -> std::collections::hash_map::Entry<'_, K, V> {
       >    |                                                                          +++
       >
       > error: could not compile `flux-core` (lib) due to 20 previous errors
       > warning: build failed, waiting for other jobs to finish...
       > error: could not compile `flux-core` (lib) due to 20 previous errors
       For full logs, run:
         nix log /nix/store/znsrrlzkdvin6rfh6a7328jsf96rbay2-libflux-0.171.0.drv
error: Cannot build '/nix/store/9pda1k81mxrplr77z5cwf7fk6gj14246-kapacitor-1.7.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/phij0yiskxpdkm83pzhpyzqxsv2igcb1-kapacitor-1.7.5

 nix build .#phylophlan
error: Cannot build '/nix/store/5k5xc7c340mg23hrh64nvhy537hzq8f1-RAxML-8.2.13.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/j3f3s7w6fhfnkypl8kjw52xgdihd5zg6-RAxML-8.2.13
       Last 25 log lines:
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > rm -f *.o raxmlHPC-PTHREADS-SSE3
       > gcc  -D_USE_PTHREADS -D__SIM_SSE3 -D_GNU_SOURCE -msse3 -O2 -fomit-frame-pointer -funroll-loops     -c -o axml.o axml.c
       > gcc  -D_USE_PTHREADS -D__SIM_SSE3 -D_GNU_SOURCE -msse3 -O2 -fomit-frame-pointer -funroll-loops     -c -o optimizeModel.o optimizeModel.c
       > gcc  -D_USE_PTHREADS -D__SIM_SSE3 -D_GNU_SOURCE -msse3 -O2 -fomit-frame-pointer -funroll-loops     -c -o multiple.o multiple.c
       > gcc  -D_USE_PTHREADS -D__SIM_SSE3 -D_GNU_SOURCE -msse3 -O2 -fomit-frame-pointer -funroll-loops     -c -o searchAlgo.o searchAlgo.c
       > gcc  -D_USE_PTHREADS -D__SIM_SSE3 -D_GNU_SOURCE -msse3 -O2 -fomit-frame-pointer -funroll-loops     -c -o topologies.o topologies.c
       > gcc  -D_USE_PTHREADS -D__SIM_SSE3 -D_GNU_SOURCE -msse3 -O2 -fomit-frame-pointer -funroll-loops     -c -o parsePartitions.o parsePartitions.c
       > gcc  -D_USE_PTHREADS -D__SIM_SSE3 -D_GNU_SOURCE -msse3 -O2 -fomit-frame-pointer -funroll-loops     -c -o treeIO.o treeIO.c
       > gcc  -D_USE_PTHREADS -D__SIM_SSE3 -D_GNU_SOURCE -msse3 -O2 -fomit-frame-pointer -funroll-loops     -c -o models.o models.c
       > gcc  -D_USE_PTHREADS -D__SIM_SSE3 -D_GNU_SOURCE -msse3 -O2 -fomit-frame-pointer -funroll-loops     -c -o bipartitionList.o bipartitionList.c
       > In file included from bipartitionList.c:46:
       > rmq.h:13:13: error: 'bool' cannot be defined via 'typedef'
       >    13 | typedef int bool;
       >       |             ^~~~
       > rmq.h:13:13: note: 'bool' is a keyword with '-std=c23' onwards
       > rmq.h:13:1: warning: useless type name in empty declaration
       >    13 | typedef int bool;
       >       | ^~~~~~~
       > make: *** [<builtin>: bipartitionList.o] Error 1
       For full logs, run:
         nix log /nix/store/5k5xc7c340mg23hrh64nvhy537hzq8f1-RAxML-8.2.13.drv
error: Cannot build '/nix/store/afqv1z8mraqzvqf4vrxqna1cb0sb1h64-phylophlan-3.1.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i1kpy1s6p6zbc1n1333rxqswpcjhgzsa-phylophlan-3.1.1
         /nix/store/jhdvb3lxfkhg4032gy00q0kvyr2fxk1s-phylophlan-3.1.1-dist

 nix build .#phpPackages.php-codesniffer
error: Cannot build '/nix/store/zznm5ww476q81w43bp0pz6kpivm33cvz-php-codesniffer-4.0.0.drv'.
       Reason: builder failed with exit code 100.
       Output paths:
         /nix/store/r4w1qdixi34444i0n9isr983zc3v3xxv-php-codesniffer-4.0.0
       Last 25 log lines:
       > unpacking source archive /nix/store/dsvxx3q7ja0sg67vjf2lglrp1hpmpid3-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: composerInstallConfigureHook
       > Setting COMPOSER_ROOT_VERSION to 4.0.0
       > Finished phase: composerInstallConfigureHook
       > Running phase: buildPhase
       > Running phase: composerInstallBuildHook
       > Setting some required environment variables for Composer...
       > Restoring Composer vendor directory to 'vendor'...
       > Generating optimized autoloader and restoring 'bin' directory...
       > No composer.lock file present. Updating dependencies to latest instead of installing from lock file. See https://getcomposer.org/install for more information.
       > Loading composer repositories with package information
       > Cannot create cache directory /homeless-shelter/.cache/composer/repo/https---repo.packagist.org/, or directory is not writable. Proceeding without cache. See also cache-read-only config if your filesystem is read-only.
       >
       > In HttpDownloader.php line 329:
       >                                                                                
       >   Network disabled, request canceled: https://repo.packagist.org/packages.jso  
       >   n                                                                            
       >                                                                                
       >
       > install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [<packages>...]
       >
       For full logs, run:
         nix log /nix/store/zznm5ww476q81w43bp0pz6kpivm33cvz-php-codesniffer-4.0.0.drv

 nix build .#chiptrack
error: Cannot build '/nix/store/zsvbm3i81z9ndyz13cgzfjc7qldnx0ml-chiptrack-0.5.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/f1qd1vnk1b9spybgcfjaq6fgaiknkxmp-chiptrack-0.5
       Last 25 log lines:
       >    Compiling wayland-protocols-plasma v0.2.0
       >    Compiling x11rb v0.13.1
       >    Compiling wayland-protocols-wlr v0.3.4
       >    Compiling wayland-protocols-plasma v0.3.4
       >    Compiling postcard v1.0.10
       >    Compiling x11-clipboard v0.9.2
       >    Compiling sctk-adwaita v0.10.1
       >    Compiling smithay-clipboard v0.7.2
       >    Compiling slint-build v1.8.0
       >    Compiling sctk-adwaita v0.8.3
       >    Compiling wat v1.217.0
       >    Compiling copypasta v0.10.1
       >    Compiling ureq v2.10.1
       >    Compiling ehttp v0.2.0
       >    Compiling chiptrack v0.5.0 (/build/source)
       >    Compiling slint-macros v1.8.0
       >    Compiling rboy v0.1.0 (https://github.com/jturcotte/rboy.git?rev=e9c0075d3e6b20419c011b271b4f70a968291678#e9c0075d)
       > error[E0412]: cannot find type `std__Rb_tree_color` in this scope
       >   --> /build/source/target/x86_64-unknown-linux-gnu/release/build/skia-bindings-6b6b2101389b2e90/out/skia/bindings.rs:13:32850
       >    |
       > 13 | ...uct std___rb_tree__Node_base { pub _M_color : std__Rb_tree_color , pub _M_parent : std___rb_tree__Node_base__Base_ptr , pub _M_left : ...
       >    |                                                  ^^^^^^^^^^^^^^^^^^ not found in this scope
       >
       > For more information about this error, try `rustc --explain E0412`.
       > error: could not compile `skia-bindings` (lib) due to 1 previous error
       For full logs, run:
         nix log /nix/store/zsvbm3i81z9ndyz13cgzfjc7qldnx0ml-chiptrack-0.5.drv

 nix build .#sc68
error: Cannot build '/nix/store/p7xqj3ds6d00rg931nvgbv4zpb04bj5l-sc68-unstable-2022-11-24.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/rikpv55gs6j1lbnfipkg1833s24js543-sc68-unstable-2022-11-24
       Last 25 log lines:
       >  2330 |   { "tst",              Ctst            ,116  },
       >       |                         ^~~~
       > opcode.c:2330:25: note: (near initialization for 'opcode_list[118].function')
       > opcode.c:1639:6: note: 'Ctst' declared here
       >  1639 | void Ctst(int value)
       >       |      ^~~~
       > opcode.c:2331:25: error: initialization of 'void (*)(void)' from incompatible pointer type 'void (*)(int)' [-Wincompatible-pointer-types]
       >  2331 |   { "unlk",             Cunlk           ,117  },
       >       |                         ^~~~~
       > opcode.c:2331:25: note: (near initialization for 'opcode_list[119].function')
       > opcode.c:1651:6: note: 'Cunlk' declared here
       >  1651 | void Cunlk(int value)
       >       |      ^~~~~
       > opcode.c:2334:25: error: initialization of 'void (*)(void)' from incompatible pointer type 'void (*)(int)' [-Wincompatible-pointer-types]
       >  2334 |   { "dc",               Fdc,            0 },
       >       |                         ^~~
       > opcode.c:2334:25: note: (near initialization for 'opcode_list[120].function')
       > opcode.c:1727:6: note: 'Fdc' declared here
       >  1727 | void Fdc(int value)
       >       |      ^~~
       > make[1]: *** [Makefile:495: as68-as68.o] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > make[1]: *** [Makefile:537: as68-opcode.o] Error 1
       > make[1]: Leaving directory '/build/code-r695/as68'
       > make: *** [Makefile:414: all-recursive] Error 1
       For full logs, run:
         nix log /nix/store/p7xqj3ds6d00rg931nvgbv4zpb04bj5l-sc68-unstable-2022-11-24.drv

╭  gaj─  ~/github.com/gaelj/nixpkgs    master ↓2  ?1  5 ──
╰─
```
