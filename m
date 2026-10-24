From: "Lythe Marvin L. Lacre" <vcs@4rsxyzt.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] contour: use lib.cmakeBool, drop postFixup codesign
Date: Sat, 24 Oct 2026 17:24:47 +0000
Message-ID: <578401.patch.617709217815@nixpkgs.nixlore.dev>
In-Reply-To: <578401@nixpkgs.nixlore.dev>
References: <578401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578401/commits/61770921781501652ba6c535edb192cba7567a26
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/contour/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index 3fdab5031248..651212d65963 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -54,10 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Dependencies are already managed by nix
   cmakeFlags = [
-    "-DCONTOUR_USE_CPM=OFF"
+    (lib.cmakeBool "CONTOUR_USE_CPM" false)
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DCONTOUR_MACOS_DEPLOY=OFF"
+    (lib.cmakeBool "CONTOUR_MACOS_DEPLOY" false)
   ];
 
   outputs = [
@@ -114,10 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
     echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
   '';
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    /usr/bin/codesign --force --sign - $out/Applications/contour.app
-  '';
-
   passthru.tests.test = nixosTests.terminal-emulators.contour;
 
   meta = {
