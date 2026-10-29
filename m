From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dwproton-bin: use mkProtonBinDerivation
Date: Thu, 29 Oct 2026 06:37:58 +0000
Message-ID: <580401.patch.80f34ad11dc1@nixpkgs.nixlore.dev>
In-Reply-To: <580401@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401/commits/80f34ad11dc1355dc8093f204fef38f1a417de74
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwproton-bin/package.nix | 74 ++++++++++--------------
 1 file changed, 32 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
index f4d4b5f12260..3942cbbdd5b8 100644
--- a/pkgs/by-name/dw/dwproton-bin/package.nix
+++ b/pkgs/by-name/dw/dwproton-bin/package.nix
@@ -1,52 +1,42 @@
 {
   lib,
-  stdenvNoCC,
+  mkProtonBinDerivation,
+  proton-bin-update-script,
   fetchzip,
-  writeScript,
-  proton-ge-bin,
-
-  steamDisplayName ? "dwproton",
 }:
-proton-ge-bin.overrideAttrs (
-  finalAttrs: _: {
-    inherit steamDisplayName;
-    inherit (finalAttrs.passthru.variants.${stdenvNoCC.hostPlatform.system}) src toolName;
+mkProtonBinDerivation (finalAttrs: {
+  steamDisplayName = "dwproton";
 
-    pname = "dwproton-bin";
-    version = "dwproton-11.0-16";
+  pname = "dwproton-bin";
+  version = "dwproton-11.0-16";
 
-    passthru = {
-      variants = {
-        "x86_64-linux" = {
-          toolName = "${finalAttrs.version}-x86_64";
-          src = fetchzip {
-            url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
-            hash = "sha256-fNAT/PRoWE5WcjGmoZYjPXx+wF0rlKuUXWQk0+P7s7U=";
-          };
-        };
+  variants = {
+    "x86_64-linux" = {
+      toolName = "${finalAttrs.version}-x86_64";
+      src = fetchzip {
+        url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
+        hash = "sha256-fNAT/PRoWE5WcjGmoZYjPXx+wF0rlKuUXWQk0+P7s7U=";
       };
-
-      updateScript = writeScript "update-dwproton" ''
-        #!/usr/bin/env nix-shell
-        #!nix-shell -i bash -p curl jq common-updater-scripts
-        version=$(curl -sL "https://dawn.wine/api/v1/repos/dawn-winery/dwproton/tags?page=1\&limit=1" | jq -r .[0].name)
-        update-source-version dwproton-bin "$version"
-      '';
     };
+  };
 
-    meta = {
-      description = ''
-        Dawn Winery's custom Proton fork with fixes for various games.
+  passthru.updateScript = proton-bin-update-script {
+    latestVersionCommand = ''
+      curl -fsSL "https://dawn.wine/api/v1/repos/dawn-winery/dwproton/releases?pre-release=false&limit=1" \
+        | jq -er '.[0].tag_name'
+    '';
+  };
 
-        (This is intended for use in the `programs.steam.extraCompatPackages` option only.)
-      '';
-      homepage = "https://dawn.wine/dawn-winery/dwproton";
-      license = lib.licenses.bsd3;
-      maintainers = with lib.maintainers; [
-        Renna42
-      ];
-      platforms = [ "x86_64-linux" ];
-      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    };
-  }
-)
+  meta = {
+    description = ''
+      Dawn Winery's custom Proton fork with fixes for various games.
+
+      (This is intended for use in the `programs.steam.extraCompatPackages` option only.)
+    '';
+    homepage = "https://dawn.wine/dawn-winery/dwproton";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      Renna42
+    ];
+  };
+})
