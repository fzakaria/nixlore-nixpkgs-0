From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nginx: make module source trees writable
Date: Sat, 25 Jul 2026 19:19:08 +0000
Message-ID: <545717.patch.8d6d3999f98c@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717/commits/8d6d3999f98c8c76e5554d869efa3f89c65f0562
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config script of multiple nginx modules must be able to write into
its source tree, so let's accumulate this logic once in nginx instead of
in multiple modules.
---
 pkgs/servers/http/nginx/generic.nix             | 12 ++++++++++--
 pkgs/servers/http/nginx/modules/lua/package.nix |  7 -------
 pkgs/servers/http/nginx/modules/njs/package.nix | 11 -----------
 3 files changed, 10 insertions(+), 20 deletions(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index c3f7f0e8a703..362a0defe732 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -167,8 +167,7 @@ stdenv.mkDerivation {
   ++ lib.optional (
     stdenv.buildPlatform != stdenv.hostPlatform
   ) "--crossbuild=${stdenv.hostPlatform.uname.system}::${stdenv.hostPlatform.uname.processor}"
-  ++ configureFlags
-  ++ map (mod: "--add-module=${mod}") modules;
+  ++ configureFlags;
 
   env = {
     NIX_CFLAGS_COMPILE = toString (
@@ -209,6 +208,15 @@ stdenv.mkDerivation {
   preConfigure = ''
     setOutputFlags=
   ''
+  # Make all modules source trees writable
+  + ''
+    for module in ${toString modules}; do
+      dst="$NIX_BUILD_TOP/$(basename "$module")"
+      cp --recursive "$module" "$dst"
+      chmod --recursive +w "$dst"
+      appendToVar configureFlags "--add-module=$dst"
+    done
+  ''
   + preConfigure
   + lib.concatMapStringsSep "\n" (mod: mod.preConfigure or "") modules;
 
diff --git a/pkgs/servers/http/nginx/modules/lua/package.nix b/pkgs/servers/http/nginx/modules/lua/package.nix
index 38a1043492ab..58c3094376ad 100644
--- a/pkgs/servers/http/nginx/modules/lua/package.nix
+++ b/pkgs/servers/http/nginx/modules/lua/package.nix
@@ -21,13 +21,6 @@ mkNginxPlugin (finalAttrs: {
   preConfigure = ''
     export LUAJIT_LIB="${luajit_openresty}/lib"
     export LUAJIT_INC="$(realpath ${luajit_openresty}/include/luajit-*)"
-
-    # make source directory writable to allow generating src/ngx_http_lua_autoconf.h
-    lua_src=$TMPDIR/lua-src
-    cp -r "${finalAttrs.src}/" "$lua_src"
-    chmod -R +w "$lua_src"
-    export configureFlags="''${configureFlags//"${finalAttrs.src}"/"$lua_src"}"
-    unset lua_src
   '';
 
   allowMemoryWriteExecute = true;
diff --git a/pkgs/servers/http/nginx/modules/njs/package.nix b/pkgs/servers/http/nginx/modules/njs/package.nix
index 34f40898aa3d..b75eca3078ea 100644
--- a/pkgs/servers/http/nginx/modules/njs/package.nix
+++ b/pkgs/servers/http/nginx/modules/njs/package.nix
@@ -18,17 +18,6 @@ mkNginxPlugin (finalAttrs: {
     hash = "sha256-Ee55QKaeZ0mYGKUroKr/AYGoOCakEonU483qkhmZdzU=";
   };
 
-  # njs module sources have to be writable during nginx build, so we copy them
-  # to a temporary directory and change the module path in the configureFlags
-  preConfigure = ''
-    NJS_SOURCE_DIR=$(readlink -m "$TMPDIR/${finalAttrs.src}")
-    mkdir -p "$(dirname "$NJS_SOURCE_DIR")"
-    cp --recursive "${finalAttrs.src}" "$NJS_SOURCE_DIR"
-    chmod -R u+rwX,go+rX "$NJS_SOURCE_DIR"
-    export configureFlags="''${configureFlags/"${finalAttrs.src}"/"$NJS_SOURCE_DIR/nginx"} --with-ld-opt='-lz'"
-    unset NJS_SOURCE_DIR
-  '';
-
   buildInputs = [
     which
     zlib
