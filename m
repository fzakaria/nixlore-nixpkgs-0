From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openscad: apply boost 1.89 patch
Date: Tue, 24 Feb 2026 22:24:54 +0000
Message-ID: <493813.patch.877191d7cd91@nixpkgs.nixlore.dev>
In-Reply-To: <493813@nixpkgs.nixlore.dev>
References: <493813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493813/commits/877191d7cd9170e52c62eb55c4dc33202c295232
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

applies archlinux upstream patch https://gitlab.archlinux.org/archlinux/packaging/packages/openscad/-/raw/ecc27e16ae6fee51c6806690d76f9ba326af79c1/boost-1.89.patch
---
 pkgs/by-name/op/openscad/boost-1.89.patch | 65 +++++++++++++++++++++++
 pkgs/by-name/op/openscad/package.nix      |  3 ++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/op/openscad/boost-1.89.patch

diff --git a/pkgs/by-name/op/openscad/boost-1.89.patch b/pkgs/by-name/op/openscad/boost-1.89.patch
new file mode 100644
index 000000000000..9b01fbcd24cb
--- /dev/null
+++ b/pkgs/by-name/op/openscad/boost-1.89.patch
@@ -0,0 +1,65 @@
+diff --git a/features/boost.prf b/features/boost.prf
+index 518d08b8f..4e092f6e7 100644
+--- a/features/boost.prf
++++ b/features/boost.prf
+@@ -17,7 +17,7 @@ CONFIG(mingw-cross-env)|CONFIG(mingw-cross-env-shared) {
+     DEFINES += BOOST_STATIC
+     DEFINES += Boost_USE_STATIC_LIBS
+   }
+-  BOOST_LINK_FLAGS = -lboost_thread_win32-mt -lboost_program_options-mt -lboost_filesystem-mt -lboost_system-mt -lboost_regex-mt -lboost_chrono-mt
++  BOOST_LINK_FLAGS = -lboost_thread_win32-mt -lboost_program_options-mt -lboost_filesystem-mt -lboost_regex-mt -lboost_chrono-mt
+ }
+ 
+ # MSYS2
+@@ -25,7 +25,7 @@ isEmpty(BOOST_LINK_FLAGS):win32-g++ {
+   DEFINES += BOOST_STATIC
+   DEFINES += BOOST_THREAD_USE_LIB
+   DEFINES += Boost_USE_STATIC_LIBS
+-  BOOST_LINK_FLAGS = -lboost_thread-mt -lboost_program_options-mt -lboost_filesystem-mt -lboost_system-mt -lboost_regex-mt
++  BOOST_LINK_FLAGS = -lboost_thread-mt -lboost_program_options-mt -lboost_filesystem-mt -lboost_regex-mt
+ } 
+ 
+ # check for OPENSCAD_LIBDIR + multithread
+@@ -33,10 +33,10 @@ isEmpty(BOOST_LINK_FLAGS) {
+   OPENSCAD_LIBDIR = $$(OPENSCAD_LIBRARIES)
+   !isEmpty(OPENSCAD_LIBDIR) {
+     exists($$OPENSCAD_LIBDIR/lib/libboost*thread-mt*) {
+-      BOOST_LINK_FLAGS = -lboost_thread-mt -lboost_program_options-mt -lboost_filesystem-mt -lboost_system-mt -lboost_regex-mt
++      BOOST_LINK_FLAGS = -lboost_thread-mt -lboost_program_options-mt -lboost_filesystem-mt -lboost_regex-mt
+     } else {
+       exists($$OPENSCAD_LIBDIR/lib/libboost*thread*) {
+-        BOOST_LINK_FLAGS = -lboost_thread -lboost_program_options -lboost_filesystem -lboost_system -lboost_regex
++        BOOST_LINK_FLAGS = -lboost_thread -lboost_program_options -lboost_filesystem -lboost_regex
+       }
+     }
+   }
+@@ -47,10 +47,10 @@ isEmpty(BOOST_LINK_FLAGS) {
+   BOOST_DIR = $$(BOOSTDIR)
+   !isEmpty(BOOST_DIR) {
+     exists($$BOOST_DIR/lib/libboost*thread-mt*) {
+-      BOOST_LINK_FLAGS = -lboost_thread-mt -lboost_program_options-mt -lboost_filesystem-mt -lboost_system-mt -lboost_regex-mt
++      BOOST_LINK_FLAGS = -lboost_thread-mt -lboost_program_options-mt -lboost_filesystem-mt -lboost_regex-mt
+     } else {
+       exists($$BOOST_DIR/lib/libboost*thread*) {
+-        BOOST_LINK_FLAGS = -lboost_thread -lboost_program_options -lboost_filesystem -lboost_system -lboost_regex
++        BOOST_LINK_FLAGS = -lboost_thread -lboost_program_options -lboost_filesystem -lboost_regex
+       }
+     }
+   }
+@@ -64,14 +64,14 @@ isEmpty(BOOST_LINK_FLAGS) {
+     BMT_TEST4 = /usr/local/lib/libboost*thread-mt* # homebrew
+     BMT_TEST5 = /opt/local/lib/libboost*thread-mt* # macports
+     exists($$BMT_TEST1)|exists($$BMT_TEST2)|exists($$BMT_TEST3)|exists($$BMT_TEST4)|exists($$BMT_TEST5) {
+-      BOOST_LINK_FLAGS = -lboost_thread-mt -lboost_program_options-mt -lboost_filesystem-mt -lboost_system-mt -lboost_regex-mt
++      BOOST_LINK_FLAGS = -lboost_thread-mt -lboost_program_options-mt -lboost_filesystem-mt -lboost_regex-mt
+     }
+   }
+ }
+ 
+ isEmpty(BOOST_LINK_FLAGS) {
+   unix|macx {
+-    BOOST_LINK_FLAGS = -lboost_thread -lboost_program_options -lboost_filesystem -lboost_system -lboost_regex
++    BOOST_LINK_FLAGS = -lboost_thread -lboost_program_options -lboost_filesystem -lboost_regex
+   }
+ }
+ 
diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
index cde2b79f3020..98dece2d945e 100644
--- a/pkgs/by-name/op/openscad/package.nix
+++ b/pkgs/by-name/op/openscad/package.nix
@@ -84,6 +84,9 @@ stdenv.mkDerivation rec {
         sed -i 's/& / \&/g;s/\*\*/\0 /g;s/^\(.\)  /\1\t/' "$out"
       '';
     })
+    # unfortunately the archlinux patch does not apply cleanly
+    # source: https://gitlab.archlinux.org/archlinux/packaging/packages/openscad/-/raw/ecc27e16ae6fee51c6806690d76f9ba326af79c1/boost-1.89.patch
+    ./boost-1.89.patch
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # ref. https://github.com/openscad/openscad/pull/4013 merged upstream
