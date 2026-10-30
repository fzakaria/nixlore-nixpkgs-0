From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] photoprism: include onnxruntime for model evaluation
Date: Fri, 30 Oct 2026 23:31:23 +0000
Message-ID: <581188.patch.34836314d2e7@nixpkgs.nixlore.dev>
In-Reply-To: <581188@nixpkgs.nixlore.dev>
References: <581188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581188/commits/34836314d2e7bd734c5f723098a047bd9af27a16
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/photoprism.nix                 |  4 +-
 pkgs/by-name/ph/photoprism/onnxruntime.nix | 54 ++++++++++++++++++++++
 pkgs/by-name/ph/photoprism/package.nix     | 11 ++++-
 3 files changed, 66 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ph/photoprism/onnxruntime.nix

diff --git a/nixos/tests/photoprism.nix b/nixos/tests/photoprism.nix
index 3e95abe2da21..a27bf95b7d4c 100644
--- a/nixos/tests/photoprism.nix
+++ b/nixos/tests/photoprism.nix
@@ -18,10 +18,12 @@
       };
     };
 
-  testScript = ''
+  testScript = /* python */ ''
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_open_port(8080)
     response = machine.succeed("curl -vvv -s -H 'Host: photoprism' http://127.0.0.1:8080/library/login")
     assert '<title>PhotoPrism</title>' in response, "Login page didn't load successfully"
+    # Make sure ONNX models are successfully loaded
+    machine.fail("journalctl -o cat -u photoprism | grep -q 'failed to load ONNX runtime'")
   '';
 }
diff --git a/pkgs/by-name/ph/photoprism/onnxruntime.nix b/pkgs/by-name/ph/photoprism/onnxruntime.nix
new file mode 100644
index 000000000000..07badbf673fc
--- /dev/null
+++ b/pkgs/by-name/ph/photoprism/onnxruntime.nix
@@ -0,0 +1,54 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  lib,
+  stdenv,
+  nix-update-script,
+}:
+
+let
+  platform = if stdenv.hostPlatform.isAarch64 then "aarch64" else "x64";
+  hash =
+    if stdenv.hostPlatform.isAarch64 then
+      "sha256-5T/Az7cuUFAx4G4TxlHBy3hCTznxXTBPR6PVuQe8+fI="
+    else
+      "sha256-oo19ZayvwG+w9BbLQJmYdz9TFMfuv3fK+QeBKDHN/Gc=";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "photoprism-onnxruntime";
+  version = "1.29.1";
+
+  # photoprism uses yalue/onnxruntime_go which expressly requires finding a version
+  # of onnxruntime whose API version matches exactly what was found at build time.
+  # for ease of packaging and maximum compatibility, we'll use on photoprism's own
+  # pre-built version of onnxruntime here and patch in any additional dependencies.
+  src = fetchurl {
+    inherit hash;
+    url = "https://dl.photoprism.app/onnx/runtime/v${finalAttrs.version}/onnxruntime-linux-${platform}-${finalAttrs.version}.tgz";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+    mkdir -p $out/lib
+    mv lib/libonnxruntime* $out/lib/
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://photoprism.app";
+    description = "Photoprism's onnxruntime";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      ipetkov
+    ];
+  };
+})
diff --git a/pkgs/by-name/ph/photoprism/package.nix b/pkgs/by-name/ph/photoprism/package.nix
index 5ec6c165553a..7a299dc1af43 100644
--- a/pkgs/by-name/ph/photoprism/package.nix
+++ b/pkgs/by-name/ph/photoprism/package.nix
@@ -31,6 +31,7 @@ let
 
   backend = callPackage ./backend.nix { inherit src version; };
   frontend = callPackage ./frontend.nix { inherit src version; };
+  onnxruntime = callPackage ./onnxruntime.nix { };
 
   fetchModel =
     { name, hash }:
@@ -111,7 +112,11 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin ${assets_path}
 
     # install backend
-    ln -s ${backend}/bin/photoprism $out/bin/photoprism
+    # NB: this must be a copy not a symlink, photoprism looks for onnxruntime
+    # relative to its binary, and if we use a symlink we'd have to link the library
+    # in with the backend derivation itself
+    cp ${backend}/bin/photoprism $out/bin/photoprism
+    ln -s ${onnxruntime}/lib $out/lib
     wrapProgram $out/bin/photoprism \
       --set PHOTOPRISM_ASSETS_PATH ${assets_path} \
       --set PHOTOPRISM_DARKTABLE_BIN ${darktable}/bin/darktable-cli \
@@ -141,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    inherit backend frontend;
+    inherit backend frontend onnxruntime;
 
     facenet = wrapModelForUpdate facenet;
     efficientformerv2_s2 = wrapModelForUpdate efficientformerv2_s2;
@@ -165,6 +170,8 @@ stdenv.mkDerivation (finalAttrs: {
         "--subpackage"
         "facenet"
         "--subpackage"
+        "onnxruntime"
+        "--subpackage"
         "sface"
         "--subpackage"
         "yahoo_open_nsfw"
