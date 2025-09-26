From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] love: fix formatting
Date: Fri, 26 Sep 2025 09:32:58 +0000
Message-ID: <446288.patch.ff7379284712@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/ff737928471228c4c569fa746f4d8af7fcd96f84
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 3dd7ee23d6a9..4f32d6e04ca5 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -82,10 +82,7 @@ stdenv.mkDerivation rec {
     # Lua 5.1 (Darwin lib name differs from Linux)
     "-DLUA_INCLUDE_DIR=${lua5_1.out}/include"
     "-DLUA_LIBRARIES=${
-      if stdenv.isDarwin then
-        "${lua5_1.out}/lib/liblua.5.1.dylib"
-      else
-        "${lua5_1.out}/lib/liblua5.1.so"
+      if stdenv.isDarwin then "${lua5_1.out}/lib/liblua.5.1.dylib" else "${lua5_1.out}/lib/liblua5.1.so"
     }"
   ]
   ++ lib.optionals stdenv.isDarwin [
