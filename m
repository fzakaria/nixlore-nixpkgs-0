From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] love: fix lua5_1 output access - use .out instead of .lib
Date: Fri, 26 Sep 2025 09:32:57 +0000
Message-ID: <446288.patch.523cef427fa8@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/523cef427fa8e759de95074e4c272ccc07bf6071
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index edf8dce03a38..3dd7ee23d6a9 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -80,12 +80,12 @@ stdenv.mkDerivation rec {
     "-DLIBLOVE_USE_SYSTEM_MODPLUG=ON"
     "-DLIBLOVE_USE_SYSTEM_MPG123=ON"
     # Lua 5.1 (Darwin lib name differs from Linux)
-    "-DLUA_INCLUDE_DIR=${lib.getDev lua5_1}/include"
+    "-DLUA_INCLUDE_DIR=${lua5_1.out}/include"
     "-DLUA_LIBRARIES=${
       if stdenv.isDarwin then
-        "${lib.getLib lua5_1}/lib/liblua.5.1.dylib"
+        "${lua5_1.out}/lib/liblua.5.1.dylib"
       else
-        "${lib.getLib lua5_1}/lib/liblua5.1.so"
+        "${lua5_1.out}/lib/liblua5.1.so"
     }"
   ]
   ++ lib.optionals stdenv.isDarwin [
