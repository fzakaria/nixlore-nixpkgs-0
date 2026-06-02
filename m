From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] azimuth: overhaul build process
Date: Tue, 02 Jun 2026 18:17:04 +0000
Message-ID: <527242.patch.35c6e44be6da@nixpkgs.nixlore.dev>
In-Reply-To: <527242@nixpkgs.nixlore.dev>
References: <527242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527242/commits/35c6e44be6da187e2524309a00e2f9421b634fc3
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azimuth/package.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/az/azimuth/package.nix b/pkgs/by-name/az/azimuth/package.nix
index ffa28ad915c6..5d1f151efda8 100644
--- a/pkgs/by-name/az/azimuth/package.nix
+++ b/pkgs/by-name/az/azimuth/package.nix
@@ -6,7 +6,6 @@
   pkg-config,
   libGL,
   which,
-  installTool ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,17 +32,30 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
   ];
 
-  makeFlags = [
-    "BUILDTYPE=release"
-    "PREFIX=${placeholder "out"}"
-    "INSTALLTOOL=${if installTool then "true" else "false"}"
-  ];
+  makeFlags = [ "BUILDTYPE=release" ];
 
   enableParallelBuilding = true;
 
+  postPatch = ''
+    patchShebangs src/azimuth/system/generate_blob_index.sh
+
+    # Modern Clang over-erroring measures
+    substituteInPlace Makefile \
+      --replace-fail \
+        '-Werror' \
+        '-Werror -Wno-uninitialized-const-pointer -Wno-default-const-init-var-unsafe'
+  '';
+
   doCheck = true;
   checkTarget = "test";
 
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -m755 out/release/host/bin/azimuth $out/bin/
+    runHook postInstall
+  '';
+
   meta = {
     description = "Metroidvania game using only vectorial graphic";
     mainProgram = "azimuth";
