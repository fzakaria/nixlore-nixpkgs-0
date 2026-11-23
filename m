From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccls: enable structuredAttrs
Date: Mon, 23 Nov 2026 15:35:16 +0000
Message-ID: <592159.patch.8124a51f4b94@nixpkgs.nixlore.dev>
In-Reply-To: <592159@nixpkgs.nixlore.dev>
References: <592159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592159/commits/8124a51f4b941e70ed5f60f3cf10eaafeb6a6b4d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccls/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cc/ccls/package.nix b/pkgs/by-name/cc/ccls/package.nix
index 789bb27e164d..5fa0a726a65f 100644
--- a/pkgs/by-name/cc/ccls/package.nix
+++ b/pkgs/by-name/cc/ccls/package.nix
@@ -32,11 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     rapidjson
   ];
 
-  cmakeFlags = [ "-DCCLS_VERSION=${finalAttrs.version}" ];
-
-  preConfigure = ''
-    cmakeFlagsArray+=(-DCMAKE_CXX_FLAGS="-fvisibility=hidden -fno-rtti")
-  '';
+  cmakeFlags = [
+    "-DCCLS_VERSION=${finalAttrs.version}"
+    "-DCMAKE_CXX_FLAGS=-fvisibility=hidden -fno-rtti"
+  ];
 
   postFixup = ''
     export wrapped=".ccls-wrapped"
@@ -49,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     chmod --reference=$out/bin/$wrapped $out/bin/ccls
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "C/c++ language server powered by clang";
     mainProgram = "ccls";
