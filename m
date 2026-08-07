From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grayjay-libcurlshim: simplify and use proper sourceRoot name
Date: Fri, 07 Aug 2026 17:58:22 +0000
Message-ID: <550255.patch.74a4ee9f1964@nixpkgs.nixlore.dev>
In-Reply-To: <550255@nixpkgs.nixlore.dev>
References: <550255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550255/commits/74a4ee9f19648784b358494b0b984a52e67ca96c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay-libcurlshim/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay-libcurlshim/package.nix b/pkgs/by-name/gr/grayjay-libcurlshim/package.nix
index b25045f21772..4451669dec24 100644
--- a/pkgs/by-name/gr/grayjay-libcurlshim/package.nix
+++ b/pkgs/by-name/gr/grayjay-libcurlshim/package.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   stdenv,
   grayjay,
   curl-impersonateFull,
@@ -11,7 +10,7 @@ stdenv.mkDerivation {
   # nixpkgs-update: no auto update
   inherit (grayjay) version src;
 
-  sourceRoot = "source/curlbind/native";
+  sourceRoot = "${grayjay.src.name}/curlbind/native";
 
   dontConfigure = true;
 
@@ -19,14 +18,11 @@ stdenv.mkDerivation {
   strictDeps = true;
   separateDebugInfo = true;
   buildInputs = [ curl-impersonateFull ];
+
   buildPhase = ''
     runHook preBuild
 
-    $CC -shared -fPIC \
-      -I ${lib.getDev curl-impersonateFull}/include \
-      "curlshim.c" \
-      -o libcurlshim.so \
-      -L ${lib.getLib curl-impersonateFull}/lib -lcurl-impersonate
+    $CC -shared -fPIC -lcurl-impersonate "curlshim.c" -o libcurlshim.so
 
     runHook postBuild
   '';
@@ -34,8 +30,7 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/lib
-    cp libcurlshim.so $out/lib/
+    install -Dm755 libcurlshim.so -t "$out/lib/"
 
     runHook postInstall
   '';
