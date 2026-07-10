From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ustream-ssl: migrate to by-name
Date: Fri, 10 Jul 2026 00:12:23 +0000
Message-ID: <540149.patch.1ea767deb9ee@nixpkgs.nixlore.dev>
In-Reply-To: <540149@nixpkgs.nixlore.dev>
References: <540149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540149/commits/1ea767deb9ee6c8014f34ffcc669ee6d4f36ae7f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/ustream-ssl/package.nix       | 57 +++++++++++++++++++
 .../libraries/ustream-ssl/default.nix         | 57 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/us/ustream-ssl/package.nix
 delete mode 100644 pkgs/development/libraries/ustream-ssl/default.nix

diff --git a/pkgs/by-name/us/ustream-ssl/package.nix b/pkgs/by-name/us/ustream-ssl/package.nix
new file mode 100644
index 000000000000..a7511f5bf090
--- /dev/null
+++ b/pkgs/by-name/us/ustream-ssl/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+  cmake,
+  pkg-config,
+  libubox-nossl,
+  ssl_implementation ? openssl,
+  openssl,
+}:
+
+stdenv.mkDerivation {
+  pname = "ustream-ssl";
+  version = "0-unstable-2025-10-03";
+
+  src = fetchgit {
+    url = "https://git.openwrt.org/project/ustream-ssl.git";
+    rev = "5a81c108d20e24724ed847cc4be033f2a74e6635";
+    hash = "sha256-IC5740+1YT3TDayath3Md3hdjuml1S1A/OWYd0GxbDc=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  preConfigure = ''
+    sed -r \
+        -e "s|ubox_include_dir libubox/ustream.h|ubox_include_dir libubox/ustream.h HINTS ${libubox-nossl}/include|g" \
+        -e "s|ubox_library NAMES ubox|ubox_library NAMES ubox HINTS ${libubox-nossl}/lib|g" \
+        -e "s|^  FIND_LIBRARY\((.+)\)|  FIND_LIBRARY\(\1 HINTS ${
+          if ssl_implementation ? lib then ssl_implementation.lib else ssl_implementation.out
+        }\)|g" \
+        -i CMakeLists.txt
+  '';
+
+  cmakeFlags = [ "-D${lib.toUpper ssl_implementation.pname}=ON" ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [ ssl_implementation ];
+
+  passthru = {
+    inherit ssl_implementation;
+  };
+
+  meta = {
+    description = "ustream SSL wrapper";
+    homepage = "https://git.openwrt.org/?p=project/ustream-ssl.git;a=summary";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [
+      fpletz
+      mkg20001
+    ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/ustream-ssl/default.nix b/pkgs/development/libraries/ustream-ssl/default.nix
deleted file mode 100644
index a7511f5bf090..000000000000
--- a/pkgs/development/libraries/ustream-ssl/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchgit,
-  cmake,
-  pkg-config,
-  libubox-nossl,
-  ssl_implementation ? openssl,
-  openssl,
-}:
-
-stdenv.mkDerivation {
-  pname = "ustream-ssl";
-  version = "0-unstable-2025-10-03";
-
-  src = fetchgit {
-    url = "https://git.openwrt.org/project/ustream-ssl.git";
-    rev = "5a81c108d20e24724ed847cc4be033f2a74e6635";
-    hash = "sha256-IC5740+1YT3TDayath3Md3hdjuml1S1A/OWYd0GxbDc=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  preConfigure = ''
-    sed -r \
-        -e "s|ubox_include_dir libubox/ustream.h|ubox_include_dir libubox/ustream.h HINTS ${libubox-nossl}/include|g" \
-        -e "s|ubox_library NAMES ubox|ubox_library NAMES ubox HINTS ${libubox-nossl}/lib|g" \
-        -e "s|^  FIND_LIBRARY\((.+)\)|  FIND_LIBRARY\(\1 HINTS ${
-          if ssl_implementation ? lib then ssl_implementation.lib else ssl_implementation.out
-        }\)|g" \
-        -i CMakeLists.txt
-  '';
-
-  cmakeFlags = [ "-D${lib.toUpper ssl_implementation.pname}=ON" ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [ ssl_implementation ];
-
-  passthru = {
-    inherit ssl_implementation;
-  };
-
-  meta = {
-    description = "ustream SSL wrapper";
-    homepage = "https://git.openwrt.org/?p=project/ustream-ssl.git;a=summary";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [
-      fpletz
-      mkg20001
-    ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db53f608389d..d46568edbe3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5548,8 +5548,6 @@ with pkgs;
 
   inherit (cosmopolitan) cosmocc;
 
-  ustream-ssl = callPackage ../development/libraries/ustream-ssl { };
-
   ustream-ssl-mbedtls = callPackage ../development/libraries/ustream-ssl {
     ssl_implementation = mbedtls;
   };
