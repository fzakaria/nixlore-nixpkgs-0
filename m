From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ipe: use Lua 5.5
Date: Wed, 07 Oct 2026 15:18:00 +0000
Message-ID: <571362.patch.2284e68c3914@nixpkgs.nixlore.dev>
In-Reply-To: <571362@nixpkgs.nixlore.dev>
References: <571362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571362/commits/2284e68c3914c535b21e18e128af7fa46019c0e8
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 instead of the generic Lua 5.2 compatibility input.
ipe 7.2.30's C++ Lua bindings already compile against Lua 5.5, but two
of its Lua scripts reassign generic for-loop variables, which Lua 5.5
makes read-only. With Lua 5.5 the GUI aborted at startup in main.lua,
and the update-styles script failed to load.

Copy the loop variables into locals before reassigning them. This is
the change upstream made to main.lua for the 7.3.1 beta, vendored
because that commit does not apply to 7.2.30. Upstream has not fixed
update-styles.lua yet.

https://github.com/otfried/ipe/commit/4c4f13ddd70f4c1d56470a455df596b9c59ae8fd

Built on x86_64-linux; libipelua links liblua.so.5.5 and all 23 installed
Lua files pass luac -p. ipescript ran a probe reporting Lua 5.5 with
working ipe bindings, the GUI started offscreen with IPELETPATH and
IPESTYLES set without Lua errors, and `ipescript update-styles` updated a
copy of the bundled ipe_logo.ipe.

Related to NixOS/nixpkgs#570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../ip/ipe/lua55-for-loop-variables.patch     | 38 +++++++++++++++++++
 pkgs/by-name/ip/ipe/package.nix               |  7 +++-
 2 files changed, 43 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ip/ipe/lua55-for-loop-variables.patch

diff --git a/pkgs/by-name/ip/ipe/lua55-for-loop-variables.patch b/pkgs/by-name/ip/ipe/lua55-for-loop-variables.patch
new file mode 100644
index 000000000000..56ff1f8a138e
--- /dev/null
+++ b/pkgs/by-name/ip/ipe/lua55-for-loop-variables.patch
@@ -0,0 +1,38 @@
+diff --git a/scripts/update-styles.lua b/scripts/update-styles.lua
+index 1265fcf..910f1a4 100644
+--- a/scripts/update-styles.lua
++++ b/scripts/update-styles.lua
+@@ -20,7 +20,8 @@ local home = os.getenv("HOME")
+ 
+ if ipestyles then
+   styleDirs = { "." }
+-  for w in string.gmatch(ipestyles, "[^:;]+") do
++  for dir in string.gmatch(ipestyles, "[^:;]+") do
++    local w = dir
+     if w == "_" then w = config.system_styles end
+     styleDirs[#styleDirs + 1] = w
+   end
+diff --git a/src/ipe/lua/main.lua b/src/ipe/lua/main.lua
+index 7f724bb..07de184 100644
+--- a/src/ipe/lua/main.lua
++++ b/src/ipe/lua/main.lua
+@@ -363,7 +363,8 @@ local home = os.getenv("HOME")
+ local ipeletpath = os.getenv("IPELETPATH")
+ if ipeletpath then
+   config.ipeletDirs = {}
+-  for w in string.gmatch(ipeletpath, prefs.fname_pattern) do
++  for ipelet in string.gmatch(ipeletpath, prefs.fname_pattern) do
++    local w = ipelet
+     if w == "_" then w = config.system_ipelets end
+     if w:sub(1,4) == "ipe:" then
+       w = config.ipedrive .. w:sub(5)
+@@ -388,7 +389,8 @@ end
+ local ipestyles = os.getenv("IPESTYLES")
+ if ipestyles then
+   config.styleDirs = {}
+-  for w in string.gmatch(ipestyles, prefs.fname_pattern) do
++  for dir in string.gmatch(ipestyles, prefs.fname_pattern) do
++    local w = dir
+     if w == "_" then w = config.system_styles end
+     if w:sub(1,4) == "ipe:" then
+       w = config.ipedrive .. w:sub(5)
diff --git a/pkgs/by-name/ip/ipe/package.nix b/pkgs/by-name/ip/ipe/package.nix
index 95e16bb49303..6beaaefadcb0 100644
--- a/pkgs/by-name/ip/ipe/package.nix
+++ b/pkgs/by-name/ip/ipe/package.nix
@@ -13,7 +13,7 @@
   libjpeg,
   libpng,
   libspiro,
-  lua5,
+  lua5_5,
   qt6Packages,
   texliveSmall,
   qhull,
@@ -40,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://salsa.debian.org/science-team/ipe/-/raw/e6dc9db1e2d889e86bfa21a95775e778f82ae802/debian/patches/0002-include-stding.patch";
       hash = "sha256-E5F7+qL0ZFTkfixO2+yIhNvKZKW0kltkHDfN+EcB/w8=";
     })
+    # Backport of https://github.com/otfried/ipe/commit/4c4f13ddd70f4c1d56470a455df596b9c59ae8fd,
+    # extended to update-styles.lua
+    ./lua55-for-loop-variables.patch
   ];
 
   nativeBuildInputs = [
@@ -56,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libpng
     libspiro
-    lua5
+    lua5_5
   ]
   ++ (with qt6Packages; [
     qtbase
