From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-ge-bin: use mkProtonBinDerivation
Date: Thu, 29 Oct 2026 06:37:57 +0000
Message-ID: <580401.patch.1b2b640957b2@nixpkgs.nixlore.dev>
In-Reply-To: <580401@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401/commits/1b2b640957b2ac357ee27ffec0dced59b6578763
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 94 +++++++----------------
 1 file changed, 28 insertions(+), 66 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index 111aee22b8a7..ef84737f4f90 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -1,15 +1,15 @@
 {
   lib,
-  stdenvNoCC,
+  mkProtonBinDerivation,
+  proton-bin-update-script,
   fetchzip,
-  writeScript,
   steamDisplayName ? null,
 }:
 assert
   steamDisplayName == null
   || throw "proton-ge-bin: The `steamDisplayName` interface has been changed to an attribute, which is overridable using `overrideAttrs`.";
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+mkProtonBinDerivation (finalAttrs: {
   # Can be overridden to alter the display name in steam
   # This could be useful if multiple versions should be installed together
   steamDisplayName = "GE-Proton";
@@ -17,71 +17,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-ge-bin";
   version = "GE-Proton11-12";
 
-  inherit (finalAttrs.passthru.variants.${stdenvNoCC.hostPlatform.system}) src toolName;
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  outputs = [
-    "out"
-    "steamcompattool"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    # Make it impossible to add to an environment. You should use the appropriate NixOS option.
-    # Also leave some breadcrumbs in the file.
-    echo "${finalAttrs.pname} should not be installed into environments. Please use programs.steam.extraCompatPackages instead." > $out
-
-    mkdir $steamcompattool
-    ln -s $src/* $steamcompattool
-    rm $steamcompattool/compatibilitytool.vdf
-    cp $src/compatibilitytool.vdf $steamcompattool
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
-      --replace-fail "$toolName" "$steamDisplayName"
-  '';
-
-  passthru = {
-    variants = {
-      "x86_64-linux" = {
-        toolName = "${finalAttrs.version}-x86_64";
-        src = fetchzip {
-          url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.gz";
-          hash = "sha256-i20g9lDz7bR0SXWmvHZHztN4m8AHkcD0/OVGSC4ZzI8=";
-        };
+  variants = {
+    "x86_64-linux" = {
+      toolName = "${finalAttrs.version}-x86_64";
+      src = fetchzip {
+        url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-x86_64.tar.gz";
+        hash = "sha256-i20g9lDz7bR0SXWmvHZHztN4m8AHkcD0/OVGSC4ZzI8=";
       };
-      "aarch64-linux" = {
-        toolName = "${finalAttrs.version}-aarch64";
-        src = fetchzip {
-          url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-aarch64.tar.gz";
-          hash = "sha256-0+ChUSgJa1IUl4yUIYAxP6hbY1oY48zzJYZkAcQZ/0Q=";
-        };
+    };
+    "aarch64-linux" = {
+      toolName = "${finalAttrs.version}-aarch64";
+      src = fetchzip {
+        url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${finalAttrs.version}/${finalAttrs.version}-aarch64.tar.gz";
+        hash = "sha256-0+ChUSgJa1IUl4yUIYAxP6hbY1oY48zzJYZkAcQZ/0Q=";
       };
     };
+  };
 
-    /*
-      We use the created releases, and not the tags, for the update script as nix-update loads releases.atom
-      that contains both. Sometimes upstream pushes the tags but the GitHub releases don't get created due to
-      CI errors. Last time this happened was on 8-33, where a tag was created but no releases were created.
-      As of 2024-03-13, there have been no announcements indicating that the CI has been fixed, and thus
-      we avoid nix-update-script and use our own update script instead.
-      See: <https://github.com/NixOS/nixpkgs/pull/294532#issuecomment-1987359650>
-    */
-    updateScript = writeScript "update-proton-ge" ''
-      #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl jq common-updater-scripts
-      repo="https://api.github.com/repos/GloriousEggroll/proton-ge-custom/releases"
-      version="$(curl -sL "$repo" | jq 'map(select(.prerelease == false)) | .[0].tag_name' --raw-output)"
-      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
-        update-source-version proton-ge-bin "$version" --ignore-same-version --source-key="variants.$platform.src"
-      done
+  /*
+    We use the created releases, and not the tags, for the update script as nix-update loads releases.atom
+    that contains both. Sometimes upstream pushes the tags but the GitHub releases don't get created due to
+    CI errors. Last time this happened was on 8-33, where a tag was created but no releases were created.
+    As of 2024-03-13, there have been no announcements indicating that the CI has been fixed, and thus
+    we avoid nix-update-script and use our own update script instead.
+    See: <https://github.com/NixOS/nixpkgs/pull/294532#issuecomment-1987359650>
+  */
+  passthru.updateScript = proton-bin-update-script {
+    latestVersionCommand = ''
+      curl -fsSL "https://api.github.com/repos/GloriousEggroll/proton-ge-custom/releases" \
+        | jq -er 'map(select(.prerelease == false)) | .[0].tag_name'
     '';
   };
 
@@ -99,7 +63,5 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       Scrumplex
       shawn8901
     ];
-    platforms = builtins.attrNames finalAttrs.passthru.variants;
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 })
