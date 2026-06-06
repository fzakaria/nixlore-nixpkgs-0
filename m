From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toluapp: move to pkgs/by-name
Date: Sat, 06 Jun 2026 23:22:47 +0000
Message-ID: <528975.patch.3eb546b18d02@nixpkgs.nixlore.dev>
In-Reply-To: <528975@nixpkgs.nixlore.dev>
References: <528975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528975/commits/3eb546b18d029469a0a7753fbbffdde984439d3c
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../environ-and-linux-is-kinda-posix.patch    | 36 +++++++++++++++
 pkgs/by-name/to/toluapp/headers.patch         | 15 +++++++
 pkgs/by-name/to/toluapp/package.nix           | 44 +++++++++++++++++++
 pkgs/development/tools/toluapp/default.nix    | 44 -------------------
 .../environ-and-linux-is-kinda-posix.patch    | 36 ---------------
 pkgs/development/tools/toluapp/headers.patch  | 15 -------
 pkgs/top-level/all-packages.nix               |  4 --
 7 files changed, 95 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/to/toluapp/environ-and-linux-is-kinda-posix.patch
 create mode 100644 pkgs/by-name/to/toluapp/headers.patch
 create mode 100644 pkgs/by-name/to/toluapp/package.nix
 delete mode 100644 pkgs/development/tools/toluapp/default.nix
 delete mode 100644 pkgs/development/tools/toluapp/environ-and-linux-is-kinda-posix.patch
 delete mode 100644 pkgs/development/tools/toluapp/headers.patch

diff --git a/pkgs/by-name/to/toluapp/environ-and-linux-is-kinda-posix.patch b/pkgs/by-name/to/toluapp/environ-and-linux-is-kinda-posix.patch
new file mode 100644
index 000000000000..6743b25cb8ab
--- /dev/null
+++ b/pkgs/by-name/to/toluapp/environ-and-linux-is-kinda-posix.patch
@@ -0,0 +1,36 @@
+As it turns out, scons doesn't inherit environment variables by
+default. Debugging this was very pleasant. -- oxij
+
+diff --git a/SConstruct b/SConstruct
+index 5c1e774..66aa4c8 100644
+--- a/SConstruct
++++ b/SConstruct
+@@ -5,13 +5,11 @@ tools = ['default']
+ if os.name == 'nt':
+ 	tools = ['mingw']
+ 
+-env = Environment(tools = tools)
++env = Environment(tools = tools, ENV = os.environ)
+ 
+ options_file = None
+-if sys.platform == 'linux2':
+-	options_file = "linux"
+ 
+-elif 'msvc' in env['TOOLS']:
++if 'msvc' in env['TOOLS']:
+ 	options_file = "msvc"
+ else:
+ 	options_file = "posix"
+diff --git a/config_posix.py b/config_posix.py
+index 2bb696c..eb4eb9b 100644
+--- a/config_posix.py
++++ b/config_posix.py
+@@ -16,7 +16,7 @@ CCFLAGS = ['-O2', '-ansi', '-Wall']
+ prefix = '/usr/local'
+ 
+ # libraries
+-LIBS = ['lua', 'lualib', 'm']
++LIBS = ['lua', 'liblua', 'm']
+ 
+ 
+ 
diff --git a/pkgs/by-name/to/toluapp/headers.patch b/pkgs/by-name/to/toluapp/headers.patch
new file mode 100644
index 000000000000..59a47bb989a9
--- /dev/null
+++ b/pkgs/by-name/to/toluapp/headers.patch
@@ -0,0 +1,15 @@
+diff --git a/include/tolua++.h b/include/tolua++.h
+index ed53449..f57d56d 100644
+--- a/include/tolua++.h
++++ b/include/tolua++.h
+@@ -43,8 +43,8 @@ extern "C" {
+
+ typedef int lua_Object;
+
+-#include "lua.h"
+-#include "lauxlib.h"
++#include <lua.h>
++#include <lauxlib.h>
+
+ struct tolua_Error
+ {
diff --git a/pkgs/by-name/to/toluapp/package.nix b/pkgs/by-name/to/toluapp/package.nix
new file mode 100644
index 000000000000..09011b667092
--- /dev/null
+++ b/pkgs/by-name/to/toluapp/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  lua5_1,
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.0.93";
+  pname = "toluapp";
+
+  src = fetchFromGitHub {
+    owner = "LuaDist";
+    repo = "toluapp";
+    rev = version;
+    sha256 = "0zd55bc8smmgk9j4cf0jpibb03lgsvl0knpwhplxbv93mcdnw7s0";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ lua5_1 ];
+
+  patches = [
+    ./environ-and-linux-is-kinda-posix.patch
+    ./headers.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required ( VERSION 2.8 )' \
+      'cmake_minimum_required ( VERSION 4.0 )'
+  '';
+
+  strictDeps = true;
+
+  meta = {
+    description = "Tool to integrate C/Cpp code with Lua";
+    homepage = "http://www.codenix.com/~tolua/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ colinsane ];
+    mainProgram = "tolua++";
+    platforms = with lib.platforms; unix;
+  };
+}
diff --git a/pkgs/development/tools/toluapp/default.nix b/pkgs/development/tools/toluapp/default.nix
deleted file mode 100644
index f1ce649c27b4..000000000000
--- a/pkgs/development/tools/toluapp/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  lua,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.0.93";
-  pname = "toluapp";
-
-  src = fetchFromGitHub {
-    owner = "LuaDist";
-    repo = "toluapp";
-    rev = version;
-    sha256 = "0zd55bc8smmgk9j4cf0jpibb03lgsvl0knpwhplxbv93mcdnw7s0";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ lua ];
-
-  patches = [
-    ./environ-and-linux-is-kinda-posix.patch
-    ./headers.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'cmake_minimum_required ( VERSION 2.8 )' \
-      'cmake_minimum_required ( VERSION 4.0 )'
-  '';
-
-  strictDeps = true;
-
-  meta = {
-    description = "Tool to integrate C/Cpp code with Lua";
-    homepage = "http://www.codenix.com/~tolua/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ colinsane ];
-    mainProgram = "tolua++";
-    platforms = with lib.platforms; unix;
-  };
-}
diff --git a/pkgs/development/tools/toluapp/environ-and-linux-is-kinda-posix.patch b/pkgs/development/tools/toluapp/environ-and-linux-is-kinda-posix.patch
deleted file mode 100644
index 6743b25cb8ab..000000000000
--- a/pkgs/development/tools/toluapp/environ-and-linux-is-kinda-posix.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-As it turns out, scons doesn't inherit environment variables by
-default. Debugging this was very pleasant. -- oxij
-
-diff --git a/SConstruct b/SConstruct
-index 5c1e774..66aa4c8 100644
---- a/SConstruct
-+++ b/SConstruct
-@@ -5,13 +5,11 @@ tools = ['default']
- if os.name == 'nt':
- 	tools = ['mingw']
- 
--env = Environment(tools = tools)
-+env = Environment(tools = tools, ENV = os.environ)
- 
- options_file = None
--if sys.platform == 'linux2':
--	options_file = "linux"
- 
--elif 'msvc' in env['TOOLS']:
-+if 'msvc' in env['TOOLS']:
- 	options_file = "msvc"
- else:
- 	options_file = "posix"
-diff --git a/config_posix.py b/config_posix.py
-index 2bb696c..eb4eb9b 100644
---- a/config_posix.py
-+++ b/config_posix.py
-@@ -16,7 +16,7 @@ CCFLAGS = ['-O2', '-ansi', '-Wall']
- prefix = '/usr/local'
- 
- # libraries
--LIBS = ['lua', 'lualib', 'm']
-+LIBS = ['lua', 'liblua', 'm']
- 
- 
- 
diff --git a/pkgs/development/tools/toluapp/headers.patch b/pkgs/development/tools/toluapp/headers.patch
deleted file mode 100644
index 59a47bb989a9..000000000000
--- a/pkgs/development/tools/toluapp/headers.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/include/tolua++.h b/include/tolua++.h
-index ed53449..f57d56d 100644
---- a/include/tolua++.h
-+++ b/include/tolua++.h
-@@ -43,8 +43,8 @@ extern "C" {
-
- typedef int lua_Object;
-
--#include "lua.h"
--#include "lauxlib.h"
-+#include <lua.h>
-+#include <lauxlib.h>
-
- struct tolua_Error
- {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eef64e3d1021..0c82a6ae9cad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4763,10 +4763,6 @@ with pkgs;
   luarocks = luaPackages.luarocks;
   luarocks-nix = luaPackages.luarocks-nix;
 
-  toluapp = callPackage ../development/tools/toluapp {
-    lua = lua5_1; # doesn't work with any other :(
-  };
-
   ### END OF LUA
 
   ### CuboCore
