From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Sun, 05 Oct 2025 23:22:59 +0000
Message-ID: <445078.c3369415958@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#issuecomment-3369415958
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews !
I've incorporated that, and rebased on the current master, after a merge from staging containing the most urgent CMake v4 parts.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445078`
Commit: `3293b64dca95a2a3b12d651b6de43d29b7f5fc1f`

---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- corto
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- levmar
- lib3mf
- lib3mf.dev
- libigl
- meshlab
- openbrf
- openmvs
- openscad
- openscad-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- snis-unwrapped
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin
- wings

### `aarch64-darwin`

  :x: 3 packages failed to build:

- meshlab
- openscad
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 11 packages built:

- corto
- levmar
- lib3mf
- lib3mf.dev
- libigl
- openmvs
- openscad-unstable
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin

---

Error logs: `aarch64-darwin`

openscad
<pre>  294 | #  define QT_DEPRECATED_X(text) Q_DECL_DEPRECATED_X(text)
      |                                 ^
/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtCore/qcompilerdetection.h:691:55: note: expanded from macro &#x27;Q_DECL_DEPRECATED_X&#x27;
  691 | #    define Q_DECL_DEPRECATED_X(text) __attribute__ ((__deprecated__(text)))
      |                                                       ^
/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk -mmacosx-version-min=10.9 -I/nix/store/2wsfr9fm6xzy0nrmisxdb01si4d1lyd4-cairo-1.18.4-dev/include/cairo -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include -I/nix/store/7qkcsn97gyn3xnd5jsnrm8mib62pa81c-libzip-1.11.4-dev/../7qkcsn97gyn3xnd5jsnrm8mib62pa81c-libzip-1.11.4-dev/include -I/nix/store/3ydndym6ivg31py7l4flz3lpc28ww15l-libxml2-2.14.6-dev/include/libxml2 -I/nix/store/fl9rvp5x46ahiw9s7inzl5w3bzjjdcfl-lib3mf-2.4.1-dev/include/lib3mf/Bindings/Cpp -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/jxw17p0zgbsl58qn711g6rsf8wgliclz-fontconfig-2.17.1-dev/include -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/w8zf8vl7gbjgpjn8d30bv83ivdcpxm9m-harfbuzz-11.2.1-dev/include/harfbuzz -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/yhl8qmck6nmll6kcl83xsmw01ymlhwpb-glib-2.84.4/lib/glib-2.0/include -Wall -Wextra -Wno-overloaded-virtual -Wno-unused-parameter -Wno-unused-variable -Wno-unused-function -Wno-format-security -Wno-sign-compare -fPIC -DOPENSCAD_VERSION=2021.01 -DOPENSCAD_SHORTVERSION=2021.01 -DOPENSCAD_YEAR=2021.0 -DOPENSCAD_MONTH=01.0 -DOPENSCAD_DAY=.0 -DDEBUG -DSTACKSIZE=8388608 -DENABLE_MDI -DUSE_QOPENGLWIDGET -DENABLE_CAIRO -DENABLE_LIBZIP -DLIB3MF_API_2 -DENABLE_LIB3MF -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0 -DENABLE_OPENCSG -DENABLE_CGAL -DCGAL_HEADER_ONLY -DUSE_SCINTILLA_EDITOR -DQSCINTILLA_DLL -DQT_NO_DEBUG -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_MACEXTRAS_LIB -DQT_GUI_LIB -DQT_CONCURRENT_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc -Isrc/ext/libtess2/Include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/4fgyvg44d1dq3wcf7sndfb2gxh70vbh6-qtmultimedia-5.15.17-dev/include/QtMultimedia -I/nix/store/gkb6zzjqp37n128ap2899965z71g0lr0-qtmacextras-5.15.17-dev/include/QtMacExtras -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtGui -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtConcurrent -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtNetwork -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtCore -Iobjects -I/nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/Frameworks/AGL.framework/Headers -I/nix/store/qd8sscq1h54j54h45fvfqvnnd1gycwqi-eigen-3.4.0-unstable-2022-05-19/include/eigen3 -I/opt/local/include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/mkspecs/macx-clang -o objects/src/Geometry.o src/Geometry.cc
2 warnings generated.
/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk -mmacosx-version-min=10.9 -I/nix/store/2wsfr9fm6xzy0nrmisxdb01si4d1lyd4-cairo-1.18.4-dev/include/cairo -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include -I/nix/store/7qkcsn97gyn3xnd5jsnrm8mib62pa81c-libzip-1.11.4-dev/../7qkcsn97gyn3xnd5jsnrm8mib62pa81c-libzip-1.11.4-dev/include -I/nix/store/3ydndym6ivg31py7l4flz3lpc28ww15l-libxml2-2.14.6-dev/include/libxml2 -I/nix/store/fl9rvp5x46ahiw9s7inzl5w3bzjjdcfl-lib3mf-2.4.1-dev/include/lib3mf/Bindings/Cpp -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/jxw17p0zgbsl58qn711g6rsf8wgliclz-fontconfig-2.17.1-dev/include -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/w8zf8vl7gbjgpjn8d30bv83ivdcpxm9m-harfbuzz-11.2.1-dev/include/harfbuzz -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/yhl8qmck6nmll6kcl83xsmw01ymlhwpb-glib-2.84.4/lib/glib-2.0/include -Wall -Wextra -Wno-overloaded-virtual -Wno-unused-parameter -Wno-unused-variable -Wno-unused-function -Wno-format-security -Wno-sign-compare -fPIC -DOPENSCAD_VERSION=2021.01 -DOPENSCAD_SHORTVERSION=2021.01 -DOPENSCAD_YEAR=2021.0 -DOPENSCAD_MONTH=01.0 -DOPENSCAD_DAY=.0 -DDEBUG -DSTACKSIZE=8388608 -DENABLE_MDI -DUSE_QOPENGLWIDGET -DENABLE_CAIRO -DENABLE_LIBZIP -DLIB3MF_API_2 -DENABLE_LIB3MF -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0 -DENABLE_OPENCSG -DENABLE_CGAL -DCGAL_HEADER_ONLY -DUSE_SCINTILLA_EDITOR -DQSCINTILLA_DLL -DQT_NO_DEBUG -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_MACEXTRAS_LIB -DQT_GUI_LIB -DQT_CONCURRENT_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc -Isrc/ext/libtess2/Include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/4fgyvg44d1dq3wcf7sndfb2gxh70vbh6-qtmultimedia-5.15.17-dev/include/QtMultimedia -I/nix/store/gkb6zzjqp37n128ap2899965z71g0lr0-qtmacextras-5.15.17-dev/include/QtMacExtras -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtGui -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtConcurrent -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtNetwork -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtCore -Iobjects -I/nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/Frameworks/AGL.framework/Headers -I/nix/store/qd8sscq1h54j54h45fvfqvnnd1gycwqi-eigen-3.4.0-unstable-2022-05-19/include/eigen3 -I/opt/local/include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/mkspecs/macx-clang -o objects/src/Polygon2d.o src/Polygon2d.cc
/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk -mmacosx-version-min=10.9 -I/nix/store/2wsfr9fm6xzy0nrmisxdb01si4d1lyd4-cairo-1.18.4-dev/include/cairo -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include -I/nix/store/7qkcsn97gyn3xnd5jsnrm8mib62pa81c-libzip-1.11.4-dev/../7qkcsn97gyn3xnd5jsnrm8mib62pa81c-libzip-1.11.4-dev/include -I/nix/store/3ydndym6ivg31py7l4flz3lpc28ww15l-libxml2-2.14.6-dev/include/libxml2 -I/nix/store/fl9rvp5x46ahiw9s7inzl5w3bzjjdcfl-lib3mf-2.4.1-dev/include/lib3mf/Bindings/Cpp -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/jxw17p0zgbsl58qn711g6rsf8wgliclz-fontconfig-2.17.1-dev/include -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/w8zf8vl7gbjgpjn8d30bv83ivdcpxm9m-harfbuzz-11.2.1-dev/include/harfbuzz -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/yhl8qmck6nmll6kcl83xsmw01ymlhwpb-glib-2.84.4/lib/glib-2.0/include -Wall -Wextra -Wno-overloaded-virtual -Wno-unused-parameter -Wno-unused-variable -Wno-unused-function -Wno-format-security -Wno-sign-compare -fPIC -DOPENSCAD_VERSION=2021.01 -DOPENSCAD_SHORTVERSION=2021.01 -DOPENSCAD_YEAR=2021.0 -DOPENSCAD_MONTH=01.0 -DOPENSCAD_DAY=.0 -DDEBUG -DSTACKSIZE=8388608 -DENABLE_MDI -DUSE_QOPENGLWIDGET -DENABLE_CAIRO -DENABLE_LIBZIP -DLIB3MF_API_2 -DENABLE_LIB3MF -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0 -DENABLE_OPENCSG -DENABLE_CGAL -DCGAL_HEADER_ONLY -DUSE_SCINTILLA_EDITOR -DQSCINTILLA_DLL -DQT_NO_DEBUG -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_MACEXTRAS_LIB -DQT_GUI_LIB -DQT_CONCURRENT_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc -Isrc/ext/libtess2/Include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/4fgyvg44d1dq3wcf7sndfb2gxh70vbh6-qtmultimedia-5.15.17-dev/include/QtMultimedia -I/nix/store/gkb6zzjqp37n128ap2899965z71g0lr0-qtmacextras-5.15.17-dev/include/QtMacExtras -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtGui -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtConcurrent -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtNetwork -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtCore -Iobjects -I/nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/Frameworks/AGL.framework/Headers -I/nix/store/qd8sscq1h54j54h45fvfqvnnd1gycwqi-eigen-3.4.0-unstable-2022-05-19/include/eigen3 -I/opt/local/include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/mkspecs/macx-clang -o objects/src/clipper-utils.o src/clipper-utils.cc
src/node.cc:107:67: error: no member named &#x27;mem_fun&#x27; in namespace &#x27;std&#x27;; did you mean &#x27;mem_fn&#x27;?
  107 |         std::for_each(this-&gt;children.begin(), this-&gt;children.end(), std::mem_fun(&amp;AbstractNode::progress_prepare));
      |                                                                          ^~~~~~~
      |                                                                          mem_fn
/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__functional/mem_fn.h:48:81: note: &#x27;mem_fn&#x27; declared here
   48 | inline _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX20 __mem_fn&lt;_Rp _Tp::*&gt; mem_fn(_Rp _Tp::*__pm) _NOEXCEPT {
      |                                                                                 ^
/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang++ -c -pipe -stdlib=libc++ -DSTACKSIZE=8388608 -O2  -arch arm64 -isysroot /nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk -mmacosx-version-min=10.9 -I/nix/store/2wsfr9fm6xzy0nrmisxdb01si4d1lyd4-cairo-1.18.4-dev/include/cairo -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include -I/nix/store/7qkcsn97gyn3xnd5jsnrm8mib62pa81c-libzip-1.11.4-dev/../7qkcsn97gyn3xnd5jsnrm8mib62pa81c-libzip-1.11.4-dev/include -I/nix/store/3ydndym6ivg31py7l4flz3lpc28ww15l-libxml2-2.14.6-dev/include/libxml2 -I/nix/store/fl9rvp5x46ahiw9s7inzl5w3bzjjdcfl-lib3mf-2.4.1-dev/include/lib3mf/Bindings/Cpp -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/jxw17p0zgbsl58qn711g6rsf8wgliclz-fontconfig-2.17.1-dev/include -I/nix/store/khbn41nwaxvkgcjpjcqrpzlisyxzsbbl-freetype-2.13.3-dev/include/freetype2 -I/nix/store/w8zf8vl7gbjgpjn8d30bv83ivdcpxm9m-harfbuzz-11.2.1-dev/include/harfbuzz -I/nix/store/v91r1bkx0ln0yp015m3ij6ab2fz9qslk-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/yhl8qmck6nmll6kcl83xsmw01ymlhwpb-glib-2.84.4/lib/glib-2.0/include -Wall -Wextra -Wno-overloaded-virtual -Wno-unused-parameter -Wno-unused-variable -Wno-unused-function -Wno-format-security -Wno-sign-compare -fPIC -DOPENSCAD_VERSION=2021.01 -DOPENSCAD_SHORTVERSION=2021.01 -DOPENSCAD_YEAR=2021.0 -DOPENSCAD_MONTH=01.0 -DOPENSCAD_DAY=.0 -DDEBUG -DSTACKSIZE=8388608 -DENABLE_MDI -DUSE_QOPENGLWIDGET -DENABLE_CAIRO -DENABLE_LIBZIP -DLIB3MF_API_2 -DENABLE_LIB3MF -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0 -DENABLE_OPENCSG -DENABLE_CGAL -DCGAL_HEADER_ONLY -DUSE_SCINTILLA_EDITOR -DQSCINTILLA_DLL -DQT_NO_DEBUG -DQT_PRINTSUPPORT_LIB -DQT_WIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_MACEXTRAS_LIB -DQT_GUI_LIB -DQT_CONCURRENT_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc -Isrc/ext/libtess2/Include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtPrintSupport -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtWidgets -I/nix/store/4fgyvg44d1dq3wcf7sndfb2gxh70vbh6-qtmultimedia-5.15.17-dev/include/QtMultimedia -I/nix/store/gkb6zzjqp37n128ap2899965z71g0lr0-qtmacextras-5.15.17-dev/include/QtMacExtras -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtGui -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtConcurrent -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtNetwork -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/include/QtCore -Iobjects -I/nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/ghspqwzhdmzj1rss36lcayyc8mrvparn-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/Frameworks/AGL.framework/Headers -I/nix/store/qd8sscq1h54j54h45fvfqvnnd1gycwqi-eigen-3.4.0-unstable-2022-05-19/include/eigen3 -I/opt/local/include -I/nix/store/54a1f96jcq1vdy2alc0whwcdbiimrhxp-qtbase-5.15.17-dev/mkspecs/macx-clang -o objects/src/polyset-utils.o src/polyset-utils.cc
1 error generated.
make: *** [Makefile:2544: objects/src/node.o] Error 1
make: *** Attente des tâches non terminées....</pre>
