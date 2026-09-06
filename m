From: "Guy Boldon" <gb@guyboldon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coolercontrol: 4.3.1 -> 5.0.1
Date: Sun, 06 Sep 2026 17:16:10 +0000
Message-ID: <560610.patch.fa1392253d43@nixpkgs.nixlore.dev>
In-Reply-To: <560610@nixpkgs.nixlore.dev>
References: <560610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560610/commits/fa1392253d432d0154e3ce3c481c09a03e8da658
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coolercontrol/coolercontrol-gui.nix       |  2 +-
 .../coolercontrol/coolercontrol-ui-data.nix   |  2 +-
 .../system/coolercontrol/coolercontrold.nix   | 28 +++++++++++++------
 .../system/coolercontrol/default.nix          |  4 +--
 4 files changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix b/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
index 5b87ee59497b..b6eca346f14c 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl.svg" -t "$out/share/icons/hicolor/scalable/apps/"
     install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl-alert.svg" -t "$out/share/icons/hicolor/scalable/apps/"
     install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl-symbolic.svg" -t "$out/share/icons/hicolor/symbolic/apps/"
-    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl-symbolic-alert.svg" -t "$out/share/icons/hicolor/symbolic/apps/"
+    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl-alert-symbolic.svg" -t "$out/share/icons/hicolor/symbolic/apps/"
   '';
 
   meta = meta // {
diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix b/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
index 02ccb3f5e7ee..ac9179071d5f 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
@@ -12,7 +12,7 @@ buildNpmPackage {
   sourceRoot = "${src.name}/coolercontrol-ui";
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-zolbx5ROiFzNhPGcOnJjEiY3W2IXI24wLKPj3wRSLXU=";
+  npmDepsHash = "sha256-7yYI4tAoCeZvm4x5BGUN/bnDExKqxrM9VOD+tO1C6Hc=";
 
   postBuild = ''
     cp -r dist $out
diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
index 879c6dcd5b53..e742954c8791 100644
--- a/pkgs/applications/system/coolercontrol/coolercontrold.nix
+++ b/pkgs/applications/system/coolercontrol/coolercontrold.nix
@@ -1,15 +1,18 @@
 {
+  lib,
   rustPlatform,
   testers,
   hwdata,
   pkg-config,
   libdrm,
+  libglvnd,
+  vulkan-loader,
   coolercontrol,
   runtimeShell,
   addDriverRunpath,
   python3Packages,
   liquidctl,
-  protobuf,
+  which,
 }:
 
 {
@@ -23,25 +26,21 @@ rustPlatform.buildRustPackage {
   inherit version src;
   sourceRoot = "${src.name}/coolercontrold";
 
-  cargoHash = "sha256-DE1m/odw90epyR8U9H1pxyJXariIHLXwk+mVYi8cu5A=";
+  cargoHash = "sha256-tbGNVyYrTRmxOqVM7mjNgwZXXcUY205mKuFjrptr+m4=";
 
   buildInputs = [
     hwdata
     libdrm
+    libglvnd
+    vulkan-loader
   ];
 
   nativeBuildInputs = [
     pkg-config
-    protobuf
     addDriverRunpath
     python3Packages.wrapPython
   ];
 
-  checkFlags = [
-    # This test has a build-machine dependency and will be removed from the normal test suite in the next release
-    "--skip=repositories::hwmon::hwmon_repo::coalescer_tests::fast_device_no_added_latency"
-  ];
-
   pythonPath = [ liquidctl ];
 
   postPatch = ''
@@ -63,8 +62,21 @@ rustPlatform.buildRustPackage {
   postFixup = ''
     addDriverRunpath "$out/bin/coolercontrold"
 
+    patchelf --add-rpath ${
+      lib.strings.makeLibraryPath [
+        # could instead patch out dynamic_loading for libdrm_amdgpu_sys in daemon/Cargo.toml,
+        # but we have to add other libraries to the search path anyway
+        libdrm
+
+        # Finding GPUs for stress-testing
+        libglvnd
+        vulkan-loader
+      ]
+    } $out/bin/coolercontrold
+
     buildPythonPath "''${pythonPath[*]}"
     wrapProgram "$out/bin/coolercontrold" \
+      --prefix PATH : ${lib.makeBinPath [ which ]} \
       --prefix PATH : $program_PATH \
       --prefix PYTHONPATH : $program_PYTHONPATH
   '';
diff --git a/pkgs/applications/system/coolercontrol/default.nix b/pkgs/applications/system/coolercontrol/default.nix
index 766bda2af9de..1ebb7a659d81 100644
--- a/pkgs/applications/system/coolercontrol/default.nix
+++ b/pkgs/applications/system/coolercontrol/default.nix
@@ -5,13 +5,13 @@
 }:
 
 let
-  version = "4.3.1";
+  version = "5.0.1";
 
   src = fetchFromGitLab {
     owner = "coolercontrol";
     repo = "coolercontrol";
     tag = version;
-    hash = "sha256-nFlaiQtc4r3FBmdhErUAucG3SQ1GWQX9ClnZXGVWjbc=";
+    hash = "sha256-48hgLZ1tyojGJFsz9ZQKC03QMrUAFuH33Z/LOXYl/aI=";
   };
 
   meta = {
