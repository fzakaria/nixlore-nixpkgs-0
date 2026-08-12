From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dwproton-bin: refactor overrideAttrs
Date: Wed, 12 Aug 2026 15:03:25 +0000
Message-ID: <551916.patch.6c6a3788df46@nixpkgs.nixlore.dev>
In-Reply-To: <551916@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916/commits/6c6a3788df46ff40f8cc7133ae096dd68bcd018c
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwproton-bin/package.nix | 34 +++++++++++++-----------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
index 01485542af74..2f0095c97cf3 100644
--- a/pkgs/by-name/dw/dwproton-bin/package.nix
+++ b/pkgs/by-name/dw/dwproton-bin/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenvNoCC,
   fetchzip,
   writeScript,
   proton-ge-bin,
@@ -9,26 +10,29 @@
 proton-ge-bin.overrideAttrs (
   finalAttrs: _: {
     inherit steamDisplayName;
+    inherit (finalAttrs.passthru.variants.${stdenvNoCC.hostPlatform.system}) src toolName;
 
     pname = "dwproton-bin";
     version = "dwproton-11.0-12";
 
-    src = fetchzip {
-      url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
-      hash = "sha256-NGyrXQcA+k87SnowFd41uq49luI32fZENTwFTma7NpI=";
-    };
-
-    preFixup = ''
-      substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
-        --replace-fail "${finalAttrs.version}" "${steamDisplayName}"
-    '';
+    passthru = {
+      variants = {
+        "x86_64-linux" = {
+          toolName = "${finalAttrs.version}-x86_64";
+          src = fetchzip {
+            url = "https://dawn.wine/dawn-winery/dwproton/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.xz";
+            hash = "sha256-NGyrXQcA+k87SnowFd41uq49luI32fZENTwFTma7NpI=";
+          };
+        };
+      };
 
-    passthru.updateScript = writeScript "update-dwproton" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl jq common-updater-scripts
-      version=$(curl -sL "https://dawn.wine/api/v1/repos/dawn-winery/dwproton/tags?page=1\&limit=1" | jq -r .[0].name)
-      update-source-version dwproton-bin "$version"
-    '';
+      updateScript = writeScript "update-dwproton" ''
+        #!/usr/bin/env nix-shell
+        #!nix-shell -i bash -p curl jq common-updater-scripts
+        version=$(curl -sL "https://dawn.wine/api/v1/repos/dawn-winery/dwproton/tags?page=1\&limit=1" | jq -r .[0].name)
+        update-source-version dwproton-bin "$version"
+      '';
+    };
 
     meta = {
       description = ''
