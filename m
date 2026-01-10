From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] xkeyboard-config_custom: move to pkgs/by-name & rename from xorg.xkeyboardconfig_custom
Date: Sat, 10 Jan 2026 18:52:37 +0000
Message-ID: <478783.patch.7672ec21d31d@nixpkgs.nixlore.dev>
In-Reply-To: <478783@nixpkgs.nixlore.dev>
References: <478783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478783/commits/7672ec21d31d282700f74e903fa0997dc6ca93e1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xkeyboard-config/custom.nix | 64 +++++++++++++++++++++
 pkgs/servers/x11/xorg/overrides.nix         | 58 -------------------
 pkgs/top-level/all-packages.nix             |  1 +
 3 files changed, 65 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/xk/xkeyboard-config/custom.nix

diff --git a/pkgs/by-name/xk/xkeyboard-config/custom.nix b/pkgs/by-name/xk/xkeyboard-config/custom.nix
new file mode 100644
index 000000000000..374112f51b08
--- /dev/null
+++ b/pkgs/by-name/xk/xkeyboard-config/custom.nix
@@ -0,0 +1,64 @@
+# xkeyboardconfig variant extensible with custom layouts.
+# See nixos/modules/services/x11/extra-layouts.nix
+{
+  lib,
+  xkeyboard-config,
+  automake,
+  ed,
+}:
+{
+  layouts ? { },
+}:
+let
+  patchIn = name: layout: ''
+    # install layout files
+    ${lib.optionalString (layout.compatFile != null) "cp '${layout.compatFile}' 'compat/${name}'"}
+    ${lib.optionalString (layout.geometryFile != null) "cp '${layout.geometryFile}' 'geometry/${name}'"}
+    ${lib.optionalString (layout.keycodesFile != null) "cp '${layout.keycodesFile}' 'keycodes/${name}'"}
+    ${lib.optionalString (layout.symbolsFile != null) "cp '${layout.symbolsFile}' 'symbols/${name}'"}
+    ${lib.optionalString (layout.typesFile != null) "cp '${layout.typesFile}' 'types/${name}'"}
+
+    # add model description
+    ${ed}/bin/ed -v rules/base.xml <<EOF
+    /<\/modelList>
+    -
+    a
+    <model>
+      <configItem>
+        <name>${name}</name>
+        <description>${layout.description}</description>
+        <vendor>${layout.description}</vendor>
+      </configItem>
+    </model>
+    .
+    w
+    EOF
+
+    # add layout description
+    ed -v rules/base.xml <<EOF
+    /<\/layoutList>
+    -
+    a
+    <layout>
+      <configItem>
+        <name>${name}</name>
+        <shortDescription>${name}</shortDescription>
+        <description>${layout.description}</description>
+        <languageList>
+          ${lib.concatMapStrings (lang: "<iso639Id>${lang}</iso639Id>\n") layout.languages}
+        </languageList>
+      </configItem>
+      <variantList/>
+    </layout>
+    .
+    w
+    EOF
+  '';
+in
+xkeyboard-config.overrideAttrs (old: {
+  nativeBuildInputs = old.nativeBuildInputs ++ [
+    automake
+    ed
+  ];
+  postPatch = lib.concatStrings (lib.mapAttrsToList patchIn layouts);
+})
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 3bcb71760ab3..8ae25cca55fb 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -58,65 +58,7 @@
 self: super:
 {
   mkfontdir = xorg.mkfontscale;
-
-  # xkeyboardconfig variant extensible with custom layouts.
-  # See nixos/modules/services/x11/extra-layouts.nix
-  xkeyboardconfig_custom =
-    {
-      layouts ? { },
-    }:
-    let
-      patchIn = name: layout: ''
-        # install layout files
-        ${lib.optionalString (layout.compatFile != null) "cp '${layout.compatFile}'   'compat/${name}'"}
-        ${lib.optionalString (layout.geometryFile != null) "cp '${layout.geometryFile}' 'geometry/${name}'"}
-        ${lib.optionalString (layout.keycodesFile != null) "cp '${layout.keycodesFile}' 'keycodes/${name}'"}
-        ${lib.optionalString (layout.symbolsFile != null) "cp '${layout.symbolsFile}'  'symbols/${name}'"}
-        ${lib.optionalString (layout.typesFile != null) "cp '${layout.typesFile}'    'types/${name}'"}
-
-        # add model description
-        ${ed}/bin/ed -v rules/base.xml <<EOF
-        /<\/modelList>
-        -
-        a
-        <model>
-          <configItem>
-            <name>${name}</name>
-            <description>${layout.description}</description>
-            <vendor>${layout.description}</vendor>
-          </configItem>
-        </model>
-        .
-        w
-        EOF
-
-        # add layout description
-        ${ed}/bin/ed -v rules/base.xml <<EOF
-        /<\/layoutList>
-        -
-        a
-        <layout>
-          <configItem>
-            <name>${name}</name>
-            <shortDescription>${name}</shortDescription>
-            <description>${layout.description}</description>
-            <languageList>
-              ${lib.concatMapStrings (lang: "<iso639Id>${lang}</iso639Id>\n") layout.languages}
-            </languageList>
-          </configItem>
-          <variantList/>
-        </layout>
-        .
-        w
-        EOF
-      '';
-    in
-    xorg.xkeyboardconfig.overrideAttrs (old: {
-      nativeBuildInputs = old.nativeBuildInputs ++ [ automake ];
-      postPatch = lib.concatStrings (lib.mapAttrsToList patchIn layouts);
-    });
 }
-
 # deprecate some packages
 // lib.optionalAttrs config.allowAliases {
   fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005"; # added 2025-09-24
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a14ad2814a34..1902a0b75c07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10188,6 +10188,7 @@ with pkgs;
   tex-gyre-math = recurseIntoAttrs (callPackages ../data/fonts/tex-gyre-math { });
 
   xkeyboard_config = xkeyboard-config;
+  xkeyboard-config_custom = callPackage ../by-name/xk/xkeyboard-config/custom.nix { };
 
   xlsx2csv = with python3Packages; toPythonApplication xlsx2csv;
 
