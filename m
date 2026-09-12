From: "[Assassin]" <ShyAssassin@assassin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renderdoc: Expose vulkan layer filenames via passthru
Date: Sat, 12 Sep 2026 12:42:23 +0000
Message-ID: <562582.patch.dbc93f870869@nixpkgs.nixlore.dev>
In-Reply-To: <562582@nixpkgs.nixlore.dev>
References: <562582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562582/commits/dbc93f870869f21d8e6cefaa627a39bc5f3cec30
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renderdoc/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/by-name/re/renderdoc/package.nix b/pkgs/by-name/re/renderdoc/package.nix
index 6a0ab872da1d..04c3afe3d92b 100644
--- a/pkgs/by-name/re/renderdoc/package.nix
+++ b/pkgs/by-name/re/renderdoc/package.nix
@@ -169,6 +169,27 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     inherit custom_swig;
     updateScript = nix-update-script { };
+
+    vulkanLayers = [
+      "renderdoc_capture.json"
+    ];
+
+    tests = {
+      vulkanLayersExist = stdenv.mkDerivation {
+        name = "renderdoc-vulkan-layers-exist";
+        dontUnpack = true;
+        buildCommand = ''
+          touch $out # Dummy file to satisfy the build system
+          for f in ${lib.concatStringsSep " " finalAttrs.passthru.vulkanLayers}; do
+            if [ ! -e "${finalAttrs.finalPackage}/share/vulkan/implicit_layer.d/$f" ]; then
+              echo "error: passthru.vulkanLayers lists '$f' but it wasn't found in" \
+                   "${finalAttrs.finalPackage}/share/vulkan/implicit_layer.d" >&2
+              exit 1
+            fi
+          done
+        '';
+      };
+    };
   };
 
   meta = {
