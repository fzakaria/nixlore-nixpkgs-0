From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] luabind: migrate to by-name, use strictDeps and structuredAttrs for attribute rename
Date: Sun, 29 Nov 2026 17:51:32 +0000
Message-ID: <595147.patch.5f18f888f93b@nixpkgs.nixlore.dev>
In-Reply-To: <595147@nixpkgs.nixlore.dev>
References: <595147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595147/commits/5f18f888f93bec95d63ff9778b347d7fbd7aa6dd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lu/luabind/0.9.1-discover-luajit.patch    | 22 ++++++++
 pkgs/by-name/lu/luabind/package.nix           | 50 +++++++++++++++++++
 .../luabind/0.9.1-discover-luajit.patch       | 22 --------
 .../development/libraries/luabind/default.nix | 47 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 72 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/lu/luabind/0.9.1-discover-luajit.patch
 create mode 100644 pkgs/by-name/lu/luabind/package.nix
 delete mode 100644 pkgs/development/libraries/luabind/0.9.1-discover-luajit.patch
 delete mode 100644 pkgs/development/libraries/luabind/default.nix

diff --git a/pkgs/by-name/lu/luabind/0.9.1-discover-luajit.patch b/pkgs/by-name/lu/luabind/0.9.1-discover-luajit.patch
new file mode 100644
index 000000000000..eab2bda7b9ca
--- /dev/null
+++ b/pkgs/by-name/lu/luabind/0.9.1-discover-luajit.patch
@@ -0,0 +1,22 @@
+diff --git a/cmake/Modules/FindLua52.cmake b/cmake/Modules/FindLua52.cmake
+index f4398e4..17377c0 100644
+--- a/cmake/Modules/FindLua52.cmake
++++ b/cmake/Modules/FindLua52.cmake
+@@ -61,7 +61,7 @@ FIND_PATH(LUA_INCLUDE_DIR lua.h
+ )
+ 
+ FIND_LIBRARY(_LUA_LIBRARY_RELEASE
+-  NAMES lua52 lua5.2 lua-5.2 lua
++  NAMES lua52 lua5.2 lua-5.2 lua luajit-5.1
+   HINTS
+   $ENV{LUA_DIR}
+   PATH_SUFFIXES lib64 lib
+@@ -75,7 +75,7 @@ FIND_LIBRARY(_LUA_LIBRARY_RELEASE
+ )
+ 
+ FIND_LIBRARY(_LUA_LIBRARY_DEBUG
+-  NAMES lua52-d lua5.2-d lua-5.2-d lua-d
++  NAMES lua52-d lua5.2-d lua-5.2-d lua-d luajit-5.1-d
+   HINTS
+   $ENV{LUA_DIR}
+   PATH_SUFFIXES lib64 lib
diff --git a/pkgs/by-name/lu/luabind/package.nix b/pkgs/by-name/lu/luabind/package.nix
new file mode 100644
index 000000000000..30e4dcc26344
--- /dev/null
+++ b/pkgs/by-name/lu/luabind/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  lua5_1,
+  boost,
+  cmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "luabind";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "Oberon00";
+    repo = "luabind";
+    rev = "49814f6b47ed99e273edc5198a6ebd7fa19e813a";
+    hash = "sha256-JcOsoQHRvdzF2rsZBW6egOwIy7+7C4wy0LiYmbV590Q";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ boost ];
+
+  propagatedBuildInputs = [ lua5_1 ];
+
+  passthru = {
+    inherit lua5_1;
+  };
+
+  # CMake 2.8.3 is deprecated and is no longer supported by CMake > 4
+  # https://github.com/NixOS/nixpkgs/issues/445447
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "cmake_minimum_required(VERSION 2.8.3)" \
+      "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  patches = [ ./0.9.1-discover-luajit.patch ];
+
+  meta = {
+    homepage = "https://github.com/Oberon00/luabind";
+    description = "Library that helps you create bindings between C++ and Lua";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/luabind/0.9.1-discover-luajit.patch b/pkgs/development/libraries/luabind/0.9.1-discover-luajit.patch
deleted file mode 100644
index eab2bda7b9ca..000000000000
--- a/pkgs/development/libraries/luabind/0.9.1-discover-luajit.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/cmake/Modules/FindLua52.cmake b/cmake/Modules/FindLua52.cmake
-index f4398e4..17377c0 100644
---- a/cmake/Modules/FindLua52.cmake
-+++ b/cmake/Modules/FindLua52.cmake
-@@ -61,7 +61,7 @@ FIND_PATH(LUA_INCLUDE_DIR lua.h
- )
- 
- FIND_LIBRARY(_LUA_LIBRARY_RELEASE
--  NAMES lua52 lua5.2 lua-5.2 lua
-+  NAMES lua52 lua5.2 lua-5.2 lua luajit-5.1
-   HINTS
-   $ENV{LUA_DIR}
-   PATH_SUFFIXES lib64 lib
-@@ -75,7 +75,7 @@ FIND_LIBRARY(_LUA_LIBRARY_RELEASE
- )
- 
- FIND_LIBRARY(_LUA_LIBRARY_DEBUG
--  NAMES lua52-d lua5.2-d lua-5.2-d lua-d
-+  NAMES lua52-d lua5.2-d lua-5.2-d lua-d luajit-5.1-d
-   HINTS
-   $ENV{LUA_DIR}
-   PATH_SUFFIXES lib64 lib
diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
deleted file mode 100644
index 647d34311622..000000000000
--- a/pkgs/development/libraries/luabind/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  lua,
-  boost,
-  cmake,
-}:
-
-stdenv.mkDerivation {
-  pname = "luabind";
-  version = "0.9.1";
-
-  src = fetchFromGitHub {
-    owner = "Oberon00";
-    repo = "luabind";
-    rev = "49814f6b47ed99e273edc5198a6ebd7fa19e813a";
-    hash = "sha256-JcOsoQHRvdzF2rsZBW6egOwIy7+7C4wy0LiYmbV590Q";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ boost ];
-
-  propagatedBuildInputs = [ lua ];
-
-  passthru = {
-    inherit lua;
-  };
-
-  # CMake 2.8.3 is deprecated and is no longer supported by CMake > 4
-  # https://github.com/NixOS/nixpkgs/issues/445447
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 2.8.3)" \
-      "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  patches = [ ./0.9.1-discover-luajit.patch ];
-
-  meta = {
-    homepage = "https://github.com/Oberon00/luabind";
-    description = "Library that helps you create bindings between C++ and Lua";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31443362e4a6..69ab3f9d0e0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5646,8 +5646,6 @@ with pkgs;
     libxml2
     ;
 
-  luabind = callPackage ../development/libraries/luabind { lua = lua5_1; };
-
   luabind_luajit = luabind.override { lua = luajit; };
 
   luksmeta = callPackage ../development/libraries/luksmeta {
