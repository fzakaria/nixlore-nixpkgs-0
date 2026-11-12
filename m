From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] level-zero: split `dev` output
Date: Thu, 12 Nov 2026 20:33:38 +0000
Message-ID: <587363.patch.023b3e3ef62e@nixpkgs.nixlore.dev>
In-Reply-To: <587363@nixpkgs.nixlore.dev>
References: <587363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587363/commits/023b3e3ef62e5836ea035f31eaf06a748bf4657e
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/level-zero/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
index b59232d07738..678f9638aa51 100644
--- a/pkgs/by-name/le/level-zero/package.nix
+++ b/pkgs/by-name/le/level-zero/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
   strictDeps = true;
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   patches = [
     # The loader checks for drivers in fixed directories before dlopen, ignoring RUNPATH
@@ -38,13 +42,19 @@ stdenv.mkDerivation (finalAttrs: {
     addDriverRunpath $out/lib/libze_loader.so
   '';
 
+  postInstall = ''
+    substituteInPlace $out/lib/pkgconfig/*.pc --replace-fail \
+      'prefix=''${pcfiledir}/../../' \
+      'prefix=${placeholder "out"}'
+  '';
+
   setupHook = ./setup-hook.sh;
 
   passthru = {
     tests = {
       inherit intel-compute-runtime openvino;
       pkg-config = testers.hasPkgConfigModules {
-        package = finalAttrs.finalPackage;
+        package = finalAttrs.finalPackage.dev;
         versionCheck = true;
       };
     };
