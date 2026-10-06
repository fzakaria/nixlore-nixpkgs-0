From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechatScripts.weechat-matrix-bridge: drop
Date: Tue, 06 Oct 2026 00:46:57 +0000
Message-ID: <570683.patch.4134fc5926a9@nixpkgs.nixlore.dev>
In-Reply-To: <570683@nixpkgs.nixlore.dev>
References: <570683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570683/commits/4134fc5926a9f8e9d68d58d10c9c8600fde19151
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/weechat.section.md               |  3 +-
 .../irc/weechat/scripts/default.nix           |  5 --
 .../scripts/weechat-matrix-bridge/default.nix | 64 -------------------
 .../weechat-matrix-bridge/library-path.patch  | 28 --------
 4 files changed, 1 insertion(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/weechat-matrix-bridge/default.nix
 delete mode 100644 pkgs/applications/networking/irc/weechat/scripts/weechat-matrix-bridge/library-path.patch

diff --git a/doc/packages/weechat.section.md b/doc/packages/weechat.section.md
index cdc9ccba5a96..60e99302879a 100644
--- a/doc/packages/weechat.section.md
+++ b/doc/packages/weechat.section.md
@@ -86,8 +86,7 @@ weechat.override {
     { availablePlugins, ... }:
     {
       scripts = with pkgs.weechatScripts; [
-        weechat-xmpp
-        weechat-matrix-bridge
+        weechat-matrix
         wee-slack
       ];
       init = ''
diff --git a/pkgs/applications/networking/irc/weechat/scripts/default.nix b/pkgs/applications/networking/irc/weechat/scripts/default.nix
index 6898a56a6357..251c662ad51f 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/default.nix
@@ -1,6 +1,5 @@
 {
   callPackage,
-  lua52Packages,
   perlPackages,
   python3Packages,
 }:
@@ -20,10 +19,6 @@
 
   weechat-grep = callPackage ./weechat-grep { };
 
-  weechat-matrix-bridge = callPackage ./weechat-matrix-bridge {
-    inherit (lua52Packages) cjson luaffi;
-  };
-
   weechat-matrix = python3Packages.callPackage ./weechat-matrix { };
 
   weechat-notify-send = python3Packages.callPackage ./weechat-notify-send { };
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix-bridge/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix-bridge/default.nix
deleted file mode 100644
index 29c761b6fbed..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix-bridge/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  curl,
-  fetchFromGitHub,
-  cjson,
-  olm,
-  luaffi,
-}:
-
-stdenv.mkDerivation {
-  pname = "weechat-matrix-bridge";
-  version = "unstable-2018-11-19";
-  src = fetchFromGitHub {
-    owner = "torhve";
-    repo = "weechat-matrix-protocol-script";
-    rev = "8d32e90d864a8f3f09ecc2857cd5dd6e39a8c3f7";
-    sha256 = "0qqd6qmkrdc0r3rnl53c3yp93fbcz7d3mdw3vq5gmdqxyym4s9lj";
-  };
-
-  patches = [
-    ./library-path.patch
-  ];
-
-  buildInputs = [
-    curl
-    cjson
-    olm
-    luaffi
-  ];
-
-  postPatch = ''
-    substituteInPlace matrix.lua \
-      --replace "/usr/bin/curl" "${curl}/bin/curl" \
-      --replace "__NIX_LIB_PATH__" "$out/lib/?.so" \
-      --replace "__NIX_OLM_PATH__" "$out/share/?.lua"
-
-    substituteInPlace olm.lua \
-      --replace "__NIX_LIB_PATH__" "$out/lib/?.so"
-  '';
-
-  passthru.scripts = [ "matrix.lua" ];
-
-  installPhase = ''
-    mkdir -p $out/{share,lib}
-
-    cp {matrix.lua,olm.lua} $out/share
-    cp ${cjson}/lib/lua/${cjson.lua.luaversion}/cjson.so $out/lib/cjson.so
-    cp ${olm}/lib/libolm.so $out/lib/libolm.so
-    cp ${luaffi}/lib/lua/${luaffi.lua.luaversion}/ffi.so $out/lib/ffi.so
-  '';
-
-  meta = {
-    description = "WeeChat script in Lua that implements the matrix.org chat protocol";
-    homepage = "https://github.com/torhve/weechat-matrix-protocol-script";
-    maintainers = [ ];
-    license = lib.licenses.mit; # see https://github.com/torhve/weechat-matrix-protocol-script/blob/0052e7275ae149dc5241226391c9b1889ecc3c6b/matrix.lua#L53
-    platforms = lib.platforms.unix;
-
-    # As of 2019-06-30, all of the dependencies are available on macOS but the
-    # package itself does not build.
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix-bridge/library-path.patch b/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix-bridge/library-path.patch
deleted file mode 100644
index d9945c2993b7..000000000000
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-matrix-bridge/library-path.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/matrix.lua b/matrix.lua
-index b79f500..32b37a2 100644
---- a/matrix.lua
-+++ b/matrix.lua
-@@ -43,6 +43,9 @@ This script maps this as follows:
- 
- ]]
- 
-+package.cpath = package.cpath .. ";__NIX_LIB_PATH__"
-+package.path = package.path .. ";__NIX_OLM_PATH__"
-+
- local json = require 'cjson' -- apt-get install lua-cjson
- local olmstatus, olm = pcall(require, 'olm') -- LuaJIT olm FFI binding ln -s ~/olm/olm.lua /usr/local/share/lua/5.1
- local w = weechat
-diff --git a/olm.lua b/olm.lua
-index 114649c..4828371 100644
---- a/olm.lua
-+++ b/olm.lua
-@@ -17,6 +17,9 @@
-  * limitations under the License.
-  */
- --]]
-+
-+package.cpath = package.cpath .. ";__NIX_LIB_PATH__"
-+
- local ffi = require'ffi'
- 
- ffi.cdef[[
