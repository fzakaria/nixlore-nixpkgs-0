From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] love: fix formatting
Date: Fri, 26 Sep 2025 09:33:01 +0000
Message-ID: <446288.patch.8d3fb39b02fb@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/8d3fb39b02fb1ec1c7e34db5d7bbe2ba07efcf39
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index bd54c37a17cd..6c9c1ad22bf3 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -78,7 +78,10 @@ stdenv.mkDerivation rec {
     # Lua 5.1 (Darwin lib name differs from Linux)
     "-DLUA_INCLUDE_DIR=${lua5_1.out}/include"
     "-DLUA_LIBRARIES=${
-      if stdenv.hostPlatform.isDarwin then "${lua5_1.out}/lib/liblua.5.1.dylib" else "${lua5_1.out}/lib/liblua5.1.so"
+      if stdenv.hostPlatform.isDarwin then
+        "${lua5_1.out}/lib/liblua.5.1.dylib"
+      else
+        "${lua5_1.out}/lib/liblua5.1.so"
     }"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
