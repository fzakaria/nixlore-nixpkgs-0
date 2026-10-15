From: "Hugo Sales" <hugo+nixpkgs@hsal.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencascade-occt: check point classification after install
Date: Thu, 15 Oct 2026 23:41:10 +0000
Message-ID: <574647.patch.f7949826e129@nixpkgs.nixlore.dev>
In-Reply-To: <574647@nixpkgs.nixlore.dev>
References: <574647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574647/commits/f7949826e12943e6e0b380816fa6117b6ade2152
X-GitHub-Login: someonewithpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Classifying a point on an edge of a box segfaults when GCC 16
miscompiles BRepClass3d_SClassifier::Perform. Run that case through
DRAWEXE so a miscompiled build fails instead of crashing FreeCAD
later.
---
 pkgs/by-name/op/opencascade-occt/package.nix | 25 ++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 1629f28f83ef..f8c6f710376e 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -84,6 +84,31 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "3RDPARTY_VTK_INCLUDE_DIR" "${lib.getDev vtk}/include/vtk")
   ];
 
+  # Classifying a point on an edge segfaults when the build is miscompiled, as with GCC 16 without -fno-ipa-cp-clone
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export LD_LIBRARY_PATH=$out/lib CASROOT=$out
+    export CSF_OCCTResourcePath=$out/share/opencascade/resources
+    export DRAWHOME=$CSF_OCCTResourcePath/DrawResources
+    export DRAWDEFAULT=$DRAWHOME/DrawDefault CSF_DrawPluginDefaults=$DRAWHOME
+    export CSF_StandardDefaults=$CSF_OCCTResourcePath/StdResource
+    export CSF_PluginDefaults=$CSF_OCCTResourcePath/StdResource
+    cat > classify.tcl <<'EOF'
+    pload MODELING
+    box b 10 10 10
+    point p 0 0 5
+    puts [bclassify b p]
+    exit
+    EOF
+    result=$($out/bin/DRAWEXE -b -f classify.tcl 2>&1)
+    echo "$result"
+    [[ $result == *"The point is ON shape"* ]]
+
+    runHook postInstallCheck
+  '';
+
   passthru = {
     tests = {
       withVtk = opencascade-occt.override { withVtk = true; };
