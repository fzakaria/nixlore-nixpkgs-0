From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse3: define alias on Darwin
Date: Wed, 11 Mar 2026 16:19:51 +0000
Message-ID: <497429.c4040409726@nixpkgs.nixlore.dev>
In-Reply-To: <497429@nixpkgs.nixlore.dev>
References: <497429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497429#issuecomment-4040409726
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497429`
Commit: `8ce4ed399479c50a003bb5136dc960b109771d02`

---
### `aarch64-darwin`

  :x: 11 packages failed to build:

- android-file-transfer
- btfs
- darwin.linux-builder
- darwin.linux-builder-x86_64
- dislocker
- gtk-frdp
- python313Packages.pyfuse3
- python313Packages.pyfuse3.dist
- python314Packages.pyfuse3
- python314Packages.pyfuse3.dist
- s3backer

  :white_check_mark: 9 packages built:

- afflib
- binwalk
- diffoscope
- diffoscope.dist
- diffoscope.man
- fuse3
- ghidra-extensions.ghidraninja-ghidra-scripts
- sleuthkit
- squashfuse

---

Error logs: `aarch64-darwin`

android-file-transfer
<pre>      |                                 ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [qt/CMakeFiles/android-file-transfer.dir/build.make:204: qt/CMakeFiles/android-file-transfer.dir/mainwindow.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:284: qt/CMakeFiles/android-file-transfer.dir/all] Error 2
make[1]: *** Attente des tâches non terminées....
[ 79%] Linking CXX executable aft-mtp-cli
ld: warning: dylib (/nix/store/7523pggzxfpxymkarxyivf0wrnk826rj-gettext-0.26/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: dylib (/nix/store/nx46x0jqb7lbvpwx9iv7n4sm20aisyjl-readline-8.3p3/lib/libreadline.dylib) was built for newer macOS version (14.0) than being linked (11.0)
ld: warning: dylib (/nix/store/ar3higrpqx1sbx9m28i5crsgmaffki49-openssl-3.6.1/lib/libcrypto.dylib) was built for newer macOS version (14.0) than being linked (11.0)
/nix/var/nix/builds/nix-49199-931959594/source/build/cli/aft-mtp-cli:
	/System/Library/Frameworks/IOKit.framework/Versions/A/IOKit (compatibility version 1.0.0, current version 275.0.0)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 2420.0.0)
	/nix/store/ar3higrpqx1sbx9m28i5crsgmaffki49-openssl-3.6.1/lib/libcrypto.3.dylib (compatibility version 3.0.0, current version 3.0.0)
	/nix/store/nx46x0jqb7lbvpwx9iv7n4sm20aisyjl-readline-8.3p3/lib/libreadline.8.dylib (compatibility version 8.3.0, current version 8.3.0)
	/nix/store/7523pggzxfpxymkarxyivf0wrnk826rj-gettext-0.26/lib/libintl.8.dylib (compatibility version 13.0.0, current version 13.5.0)
	/usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 2000.63.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
[ 79%] Built target aft-mtp-cli
make: *** [Makefile:136: all] Error 2</pre>

btfs
<pre>      |                       ^
/nix/store/lhwxs9dqj8h2cliqnwgljbg6w2v3dmdj-libtorrent-rasterbar-2.0.11-dev/include/libtorrent/session.hpp:208:3: note: &#x27;session&#x27; has been explicitly marked deprecated here
  208 |                 TORRENT_DEPRECATED
      |                 ^
/nix/store/lhwxs9dqj8h2cliqnwgljbg6w2v3dmdj-libtorrent-rasterbar-2.0.11-dev/include/libtorrent/aux_/deprecated.hpp:37:31: note: expanded from macro &#x27;TORRENT_DEPRECATED&#x27;
   37 | # define TORRENT_DEPRECATED [[deprecated]]
      |                               ^
btfs.cc:989:21: error: assigning to &#x27;typeof(int (*)(const char *, struct fuse_darwin_attr *, struct fuse_file_info *))&#x27; (aka &#x27;int (*)(const char *, struct fuse_darwin_attr *, struct fuse_file_info *)&#x27;) from incompatible type &#x27;int (const char *, struct stat *, struct fuse_file_info *)&#x27;: type mismatch at 2nd parameter (&#x27;struct fuse_darwin_attr *&#x27; vs &#x27;struct stat *&#x27;)
  989 |         btfs_ops.getattr = btfs_getattr;
      |                            ^~~~~~~~~~~~
btfs.cc:990:21: error: assigning to &#x27;typeof(int (*)(const char *, void *, fuse_darwin_fill_dir_t, off_t, struct fuse_file_info *, enum fuse_readdir_flags))&#x27; (aka &#x27;int (*)(const char *, void *, int (*)(void *, const char *, const fuse_darwin_attr *, long long, fuse_fill_dir_flags), long long, fuse_file_info *, fuse_readdir_flags)&#x27;) from incompatible type &#x27;int (const char *, void *, fuse_fill_dir_t, off_t, struct fuse_file_info *, enum fuse_readdir_flags)&#x27; (aka &#x27;int (const char *, void *, int (*)(void *, const char *, const stat *, long long, fuse_fill_dir_flags), long long, fuse_file_info *, fuse_readdir_flags)&#x27;): type mismatch at 3rd parameter (&#x27;fuse_darwin_fill_dir_t&#x27; (aka &#x27;int (*)(void *, const char *, const fuse_darwin_attr *, long long, fuse_fill_dir_flags)&#x27;) vs &#x27;fuse_fill_dir_t&#x27; (aka &#x27;int (*)(void *, const char *, const stat *, long long, fuse_fill_dir_flags)&#x27;))
  990 |         btfs_ops.readdir = btfs_readdir;
      |                            ^~~~~~~~~~~~
btfs.cc:993:20: error: assigning to &#x27;typeof(int (*)(const char *, struct statfs *))&#x27; (aka &#x27;int (*)(const char *, struct statfs *)&#x27;) from incompatible type &#x27;int (const char *, struct statvfs *)&#x27;: type mismatch at 2nd parameter (&#x27;struct statfs *&#x27; vs &#x27;struct statvfs *&#x27;)
  993 |         btfs_ops.statfs = btfs_statfs;
      |                           ^~~~~~~~~~~
10 warnings and 3 errors generated.
make[1]: *** [Makefile:423: btfs-btfs.o] Error 1
make[1] : on quitte le répertoire « /nix/var/nix/builds/nix-49199-931959595/source/src »
make: *** [Makefile:353: all-recursive] Error 1</pre>

dislocker
<pre>[ 92%] Building C object src/CMakeFiles/dislocker-fuse.dir/dislocker-fuse.c.o
[ 93%] Linking C shared module libdislocker.bundle
/nix/var/nix/builds/nix-49199-931959596/source/src/dislocker-fuse.c:178:13: error: incompatible function pointer types initializing &#x27;typeof(int (*)(const char *, struct fuse_darwin_attr *, struct fuse_file_info *))&#x27; (aka &#x27;int (*)(const char *, struct fuse_darwin_attr *, struct fuse_file_info *)&#x27;) with an expression of type &#x27;int (const char *, struct stat *, struct fuse_file_info *)&#x27; [-Wincompatible-function-pointer-types]
  178 |         .getattr = fs_getattr,
      |                    ^~~~~~~~~~
/nix/var/nix/builds/nix-49199-931959596/source/src/dislocker-fuse.c:179:13: error: incompatible function pointer types initializing &#x27;typeof(int (*)(const char *, void *, fuse_darwin_fill_dir_t, off_t, struct fuse_file_info *, enum fuse_readdir_flags))&#x27; (aka &#x27;int (*)(const char *, void *, int (*)(void *, const char *, const struct fuse_darwin_attr *, long long, enum fuse_fill_dir_flags), long long, struct fuse_file_info *, enum fuse_readdir_flags)&#x27;) with an expression of type &#x27;int (const char *, void *, fuse_fill_dir_t, off_t, struct fuse_file_info *, enum fuse_readdir_flags)&#x27; (aka &#x27;int (const char *, void *, int (*)(void *, const char *, const struct stat *, long long, enum fuse_fill_dir_flags), long long, struct fuse_file_info *, enum fuse_readdir_flags)&#x27;) [-Wincompatible-function-pointer-types]
  179 |         .readdir = fs_readdir,
      |                    ^~~~~~~~~~
2 errors generated.
make[2]: *** [src/CMakeFiles/dislocker-fuse.dir/build.make:79: src/CMakeFiles/dislocker-fuse.dir/dislocker-fuse.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:219: src/CMakeFiles/dislocker-fuse.dir/all] Error 2
make[1]: *** Attente des tâches non terminées....
[ 95%] Linking C executable dislocker-file
[ 96%] Linking C executable dislocker-metadata
[ 96%] Built target dislocker_bundle
[ 98%] Linking C executable dislocker-bek
[ 98%] Built target dislocker-file
[ 98%] Built target dislocker-metadata
[ 98%] Built target dislocker-bek
make: *** [Makefile:136: all] Error 2</pre>

gtk-frdp
<pre> 1671 |         g_warning (&quot;Content of a directory was requested!&quot;);
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/frdp-channel-clipboard.c:1598:41: note: initialize the variable &#x27;stream&#x27; to silence this warning
 1598 |   GFileInputStream               *stream;
      |                                         ^
      |                                          = NULL
../src/frdp-channel-clipboard.c:1716:47: warning: incompatible pointer types passing &#x27;struct fuse_entry_param *&#x27; to parameter of type &#x27;const struct fuse_darwin_entry_param *&#x27; [-Wincompatible-pointer-types]
 1716 |           fuse_reply_entry (request-&gt;request, &amp;entry);
      |                                               ^~~~~~
/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3/fuse_lowlevel.h:1495:2: note: passing argument to parameter here
 1495 |         fuse_reply_entry,
      |         ^
../src/frdp-channel-clipboard.c:1724:46: warning: incompatible pointer types passing &#x27;struct stat *&#x27; to parameter of type &#x27;const struct fuse_darwin_attr *&#x27; [-Wincompatible-pointer-types]
 1724 |           fuse_reply_attr (request-&gt;request, &amp;attr, 1);
      |                                              ^~~~~
/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3/fuse_lowlevel.h:1538:2: note: passing argument to parameter here
 1538 |         fuse_reply_attr,
      |         ^
10 warnings generated.
ninja: build stopped: subcommand failed.</pre>

python313Packages.pyfuse3
<pre>copying src/pyfuse3/gettime.h -&gt; build/lib.macosx-14.0-arm64-cpython-313/pyfuse3
copying src/pyfuse3/handlers.pxi -&gt; build/lib.macosx-14.0-arm64-cpython-313/pyfuse3
copying src/pyfuse3/internal.pxi -&gt; build/lib.macosx-14.0-arm64-cpython-313/pyfuse3
copying src/pyfuse3/macros.c -&gt; build/lib.macosx-14.0-arm64-cpython-313/pyfuse3
copying src/pyfuse3/macros.pxd -&gt; build/lib.macosx-14.0-arm64-cpython-313/pyfuse3
copying src/pyfuse3/py.typed -&gt; build/lib.macosx-14.0-arm64-cpython-313/pyfuse3
copying src/pyfuse3/pyfuse3.h -&gt; build/lib.macosx-14.0-arm64-cpython-313/pyfuse3
copying src/pyfuse3/xattr.h -&gt; build/lib.macosx-14.0-arm64-cpython-313/pyfuse3
running build_ext
[1/1] Cythonizing src/pyfuse3/__init__.pyx
building &#x27;pyfuse3.__init__&#x27; extension
creating build/temp.macosx-14.0-arm64-cpython-313/src/pyfuse3
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -IInclude -I/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/include/python3.13 -c src/pyfuse3/__init__.c -o build/temp.macosx-14.0-arm64-cpython-313/src/pyfuse3/__init__.o -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3 -DFUSE_USE_VERSION=32 -Wall -Wextra -Wconversion -Wsign-compare -Wno-unused-function -Wno-implicit-fallthrough -Wno-unused-parameter
src/pyfuse3/__init__.c:1178:10: fatal error: &#x27;linux/fs.h&#x27; file not found
 1178 | #include &lt;linux/fs.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
error: command &#x27;/nix/store/vl936sd1vj8s008akm3gibkgyqk30qhz-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.pyfuse3
<pre>copying src/pyfuse3/gettime.h -&gt; build/lib.macosx-14.0-arm64-cpython-314/pyfuse3
copying src/pyfuse3/handlers.pxi -&gt; build/lib.macosx-14.0-arm64-cpython-314/pyfuse3
copying src/pyfuse3/internal.pxi -&gt; build/lib.macosx-14.0-arm64-cpython-314/pyfuse3
copying src/pyfuse3/macros.c -&gt; build/lib.macosx-14.0-arm64-cpython-314/pyfuse3
copying src/pyfuse3/macros.pxd -&gt; build/lib.macosx-14.0-arm64-cpython-314/pyfuse3
copying src/pyfuse3/py.typed -&gt; build/lib.macosx-14.0-arm64-cpython-314/pyfuse3
copying src/pyfuse3/pyfuse3.h -&gt; build/lib.macosx-14.0-arm64-cpython-314/pyfuse3
copying src/pyfuse3/xattr.h -&gt; build/lib.macosx-14.0-arm64-cpython-314/pyfuse3
running build_ext
[1/1] Cythonizing src/pyfuse3/__init__.pyx
building &#x27;pyfuse3.__init__&#x27; extension
creating build/temp.macosx-14.0-arm64-cpython-314/src/pyfuse3
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -IInclude -I/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/include/python3.14 -c src/pyfuse3/__init__.c -o build/temp.macosx-14.0-arm64-cpython-314/src/pyfuse3/__init__.o -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3 -DFUSE_USE_VERSION=32 -Wall -Wextra -Wconversion -Wsign-compare -Wno-unused-function -Wno-implicit-fallthrough -Wno-unused-parameter
src/pyfuse3/__init__.c:1178:10: fatal error: &#x27;linux/fs.h&#x27; file not found
 1178 | #include &lt;linux/fs.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
error: command &#x27;/nix/store/vl936sd1vj8s008akm3gibkgyqk30qhz-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

s3backer
<pre>clang -DHAVE_CONFIG_H -I.    -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3  -g -O3 -pipe -Wall -Wcast-align -Wchar-subscripts -Wcomment -Wformat -Wimplicit -Wmissing-declarations -Wmissing-prototypes -Wnested-externs -Wno-long-long -Wparentheses -Wpointer-arith -Wredundant-decls -Wreturn-type -Wswitch -Wtrigraphs -Wuninitialized -Wunused -Wwrite-strings -Wshadow -Wstrict-prototypes -Wcast-qual -g -O2 -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3 -I/nix/store/j8lis5jcgizqqxzra99n6hwjm36j8iz7-zstd-1.5.7-dev/include -c -o s3backer-block_cache.o `test -f &#x27;block_cache.c&#x27; || echo &#x27;./&#x27;`block_cache.c
clang -DHAVE_CONFIG_H -I.    -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3  -g -O3 -pipe -Wall -Wcast-align -Wchar-subscripts -Wcomment -Wformat -Wimplicit -Wmissing-declarations -Wmissing-prototypes -Wnested-externs -Wno-long-long -Wparentheses -Wpointer-arith -Wredundant-decls -Wreturn-type -Wswitch -Wtrigraphs -Wuninitialized -Wunused -Wwrite-strings -Wshadow -Wstrict-prototypes -Wcast-qual -g -O2 -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3 -I/nix/store/j8lis5jcgizqqxzra99n6hwjm36j8iz7-zstd-1.5.7-dev/include -c -o s3backer-block_part.o `test -f &#x27;block_part.c&#x27; || echo &#x27;./&#x27;`block_part.c
clang -DHAVE_CONFIG_H -I.    -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3  -g -O3 -pipe -Wall -Wcast-align -Wchar-subscripts -Wcomment -Wformat -Wimplicit -Wmissing-declarations -Wmissing-prototypes -Wnested-externs -Wno-long-long -Wparentheses -Wpointer-arith -Wredundant-decls -Wreturn-type -Wswitch -Wtrigraphs -Wuninitialized -Wunused -Wwrite-strings -Wshadow -Wstrict-prototypes -Wcast-qual -g -O2 -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3 -I/nix/store/j8lis5jcgizqqxzra99n6hwjm36j8iz7-zstd-1.5.7-dev/include -c -o s3backer-dcache.o `test -f &#x27;dcache.c&#x27; || echo &#x27;./&#x27;`dcache.c
clang -DHAVE_CONFIG_H -I.    -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3  -g -O3 -pipe -Wall -Wcast-align -Wchar-subscripts -Wcomment -Wformat -Wimplicit -Wmissing-declarations -Wmissing-prototypes -Wnested-externs -Wno-long-long -Wparentheses -Wpointer-arith -Wredundant-decls -Wreturn-type -Wswitch -Wtrigraphs -Wuninitialized -Wunused -Wwrite-strings -Wshadow -Wstrict-prototypes -Wcast-qual -g -O2 -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3 -I/nix/store/j8lis5jcgizqqxzra99n6hwjm36j8iz7-zstd-1.5.7-dev/include -c -o s3backer-ec_protect.o `test -f &#x27;ec_protect.c&#x27; || echo &#x27;./&#x27;`ec_protect.c
clang -DHAVE_CONFIG_H -I.    -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3  -g -O3 -pipe -Wall -Wcast-align -Wchar-subscripts -Wcomment -Wformat -Wimplicit -Wmissing-declarations -Wmissing-prototypes -Wnested-externs -Wno-long-long -Wparentheses -Wpointer-arith -Wredundant-decls -Wreturn-type -Wswitch -Wtrigraphs -Wuninitialized -Wunused -Wwrite-strings -Wshadow -Wstrict-prototypes -Wcast-qual -g -O2 -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3 -I/nix/store/j8lis5jcgizqqxzra99n6hwjm36j8iz7-zstd-1.5.7-dev/include -c -o s3backer-zero_cache.o `test -f &#x27;zero_cache.c&#x27; || echo &#x27;./&#x27;`zero_cache.c
clang -DHAVE_CONFIG_H -I.    -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3  -g -O3 -pipe -Wall -Wcast-align -Wchar-subscripts -Wcomment -Wformat -Wimplicit -Wmissing-declarations -Wmissing-prototypes -Wnested-externs -Wno-long-long -Wparentheses -Wpointer-arith -Wredundant-decls -Wreturn-type -Wswitch -Wtrigraphs -Wuninitialized -Wunused -Wwrite-strings -Wshadow -Wstrict-prototypes -Wcast-qual -g -O2 -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3 -I/nix/store/j8lis5jcgizqqxzra99n6hwjm36j8iz7-zstd-1.5.7-dev/include -c -o s3backer-erase.o `test -f &#x27;erase.c&#x27; || echo &#x27;./&#x27;`erase.c
clang -DHAVE_CONFIG_H -I.    -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3  -g -O3 -pipe -Wall -Wcast-align -Wchar-subscripts -Wcomment -Wformat -Wimplicit -Wmissing-declarations -Wmissing-prototypes -Wnested-externs -Wno-long-long -Wparentheses -Wpointer-arith -Wredundant-decls -Wreturn-type -Wswitch -Wtrigraphs -Wuninitialized -Wunused -Wwrite-strings -Wshadow -Wstrict-prototypes -Wcast-qual -g -O2 -I/nix/store/spag82b035qrpdxc5vdkc2wly57830b4-macfuse-stubs-5.1.3/include/fuse3 -I/nix/store/j8lis5jcgizqqxzra99n6hwjm36j8iz7-zstd-1.5.7-dev/include -c -o s3backer-fuse_ops.o `test -f &#x27;fuse_ops.c&#x27; || echo &#x27;./&#x27;`fuse_ops.c
fuse_ops.c:106:19: error: incompatible function pointer types initializing &#x27;typeof(int (*)(const char *, struct fuse_darwin_attr *, struct fuse_file_info *))&#x27; (aka &#x27;int (*)(const char *, struct fuse_darwin_attr *, struct fuse_file_info *)&#x27;) with an expression of type &#x27;int (const char *, struct stat *, struct fuse_file_info *)&#x27; [-Wincompatible-function-pointer-types]
  106 |     .getattr    = fuse_op_getattr,
      |                   ^~~~~~~~~~~~~~~
fuse_ops.c:107:19: error: incompatible function pointer types initializing &#x27;typeof(int (*)(const char *, void *, fuse_darwin_fill_dir_t, off_t, struct fuse_file_info *, enum fuse_readdir_flags))&#x27; (aka &#x27;int (*)(const char *, void *, int (*)(void *, const char *, const struct fuse_darwin_attr *, long long, enum fuse_fill_dir_flags), long long, struct fuse_file_info *, enum fuse_readdir_flags)&#x27;) with an expression of type &#x27;int (const char *, void *, fuse_fill_dir_t, off_t, struct fuse_file_info *, enum fuse_readdir_flags)&#x27; (aka &#x27;int (const char *, void *, int (*)(void *, const char *, const struct stat *, long long, enum fuse_fill_dir_flags), long long, struct fuse_file_info *, enum fuse_readdir_flags)&#x27;) [-Wincompatible-function-pointer-types]
  107 |     .readdir    = fuse_op_readdir,
      |                   ^~~~~~~~~~~~~~~
fuse_ops.c:111:19: error: incompatible function pointer types initializing &#x27;typeof(int (*)(const char *, struct statfs *))&#x27; (aka &#x27;int (*)(const char *, struct statfs *)&#x27;) with an expression of type &#x27;int (const char *, struct statvfs *)&#x27; [-Wincompatible-function-pointer-types]
  111 |     .statfs     = fuse_op_statfs,
      |                   ^~~~~~~~~~~~~~
3 errors generated.
make[1]: *** [Makefile:917: s3backer-fuse_ops.o] Error 1
make[1] : on quitte le répertoire « /nix/var/nix/builds/nix-49199-931959600/source »
make: *** [Makefile:583: all] Error 2</pre>
