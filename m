From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] macaulay2: switch to custom wrapper
Date: Fri, 02 Oct 2026 21:13:34 +0000
Message-ID: <569586.patch.40d891e02ba1@nixpkgs.nixlore.dev>
In-Reply-To: <569586@nixpkgs.nixlore.dev>
References: <569586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569586/commits/40d891e02ba1a3e70b53561e77bb5610bc2d4495
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macaulay2/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index 425886aaf2cf..dcdbda09fc59 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -196,10 +196,9 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   postInstall = ''
-    substituteInPlace "$out/bin/M2" \
-      --replace-fail "/bin/sh" "${runtimeShell}"
+    rm "$out/bin/M2"
 
-    wrapProgram "$out/bin/M2-binary" \
+    makeWrapper "$out/bin/M2-binary" "$out/bin/M2" \
       --prefix PATH : ${
         lib.makeBinPath [
           _4ti2
@@ -215,7 +214,9 @@ stdenv.mkDerivation (finalAttrs: {
           topcom
         ]
       } \
-      --prefix ${if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"} : ${
+      --prefix ${
+        if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"
+      } : $out/lib/Macaulay2/lib:${
         lib.makeLibraryPath [
           cddlib
           flint
