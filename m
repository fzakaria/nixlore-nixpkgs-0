From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dragonfly-reverb: add build options
Date: Wed, 17 Dec 2025 16:25:52 +0000
Message-ID: <471715.patch.b0e781c107e6@nixpkgs.nixlore.dev>
In-Reply-To: <471715@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715/commits/b0e781c107e6da77a89ad6f7590f861240e9eb17
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dragonfly-reverb/package.nix | 75 +++++++++++++++-----
 1 file changed, 59 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
index ebab5b7e9357..75c001408e26 100644
--- a/pkgs/by-name/dr/dragonfly-reverb/package.nix
+++ b/pkgs/by-name/dr/dragonfly-reverb/package.nix
@@ -6,6 +6,12 @@
   libGL,
   pkg-config,
   libx11,
+
+  buildStandalone ? true,
+  buildVST3 ? true,
+  buildVST2 ? true,
+  buildLV2 ? true,
+  buildCLAP ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,9 +26,22 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  postPatch = ''
-    patchShebangs dpf/utils/generate-ttl.sh
-  '';
+  postPatch =
+    let
+      targets = lib.concatStringsSep " " [
+        (lib.optionalString buildStandalone "jack")
+        (lib.optionalString buildVST3 "vst3")
+        (lib.optionalString buildVST2 "vst2")
+        (lib.optionalString buildLV2 "lv2_sep")
+        (lib.optionalString buildCLAP "clap")
+      ];
+    in
+    ''
+      patchShebangs dpf/utils/generate-ttl.sh
+
+      substituteInPlace plugins/*/Makefile \
+        --replace-fail "TARGETS = jack lv2_sep vst2 vst3 clap" "TARGETS = ${targets}"
+    '';
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
@@ -33,19 +52,43 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin
-    mkdir -p $out/lib/lv2/
-    mkdir -p $out/lib/vst/
-    mkdir -p $out/lib/vst3/
-    mkdir -p $out/lib/clap/
-    cd bin
-    for bin in DragonflyEarlyReflections DragonflyPlateReverb DragonflyHallReverb DragonflyRoomReverb; do
-      cp -a $bin        $out/bin/
-      cp -a $bin-vst.so $out/lib/vst/
-      cp -a $bin.vst3   $out/lib/vst3/
-      cp -a $bin.clap   $out/lib/clap/
-      cp -a $bin.lv2/   $out/lib/lv2/ ;
-    done
+
+    ${lib.optionalString buildVST3 ''
+      mkdir -p $out/lib/vst3
+    ''}
+
+    ${lib.optionalString buildLV2 ''
+      mkdir -p $out/lib/lv2
+    ''}
+
+    ${lib.optionalString buildCLAP ''
+      mkdir -p $out/lib/clap
+    ''}
+
+    pushd bin
+      for bin in DragonflyEarlyReflections DragonflyPlateReverb DragonflyHallReverb DragonflyRoomReverb; do
+        ${lib.optionalString buildStandalone ''
+          install -Dm755 $bin -t $out/bin
+        ''}
+
+        ${lib.optionalString buildVST3 ''
+          cp -r $bin.vst3 $out/lib/vst3
+        ''}
+
+        ${lib.optionalString buildVST2 ''
+          install -Dm755 $bin-vst.so -t $out/lib/vst
+        ''}
+
+        ${lib.optionalString buildLV2 ''
+          cp -r $bin.lv2 $out/lib/lv2
+        ''}
+
+        ${lib.optionalString buildCLAP ''
+          cp -r $bin.clap $out/lib/clap
+        ''}
+      done
+    popd
+
     runHook postInstall
   '';
 
