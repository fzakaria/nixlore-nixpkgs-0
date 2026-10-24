From: "Hans Puac" <hans.puac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime4{,-dev}: add aarch64-darwin support
Date: Sat, 24 Oct 2026 17:59:40 +0000
Message-ID: <578414.patch.4ae91fa4a878@nixpkgs.nixlore.dev>
In-Reply-To: <578414@nixpkgs.nixlore.dev>
References: <578414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578414/commits/4ae91fa4a878a2ff32de01d414c96b5f46da49f8
X-GitHub-Login: hpuac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the official macOS app bundles, expose subl, and include macOS
sources in the existing updater. Linux derivations remain unchanged.

Assisted-by: Codex (GPT-6.1 Sol)
---
 .../applications/editors/sublime/4/common.nix | 228 +++++++++++-------
 .../editors/sublime/4/packages.nix            |   2 +
 2 files changed, 141 insertions(+), 89 deletions(-)

diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
index 5aa5e248eff9..6da47c76e34e 100644
--- a/pkgs/applications/editors/sublime/4/common.nix
+++ b/pkgs/applications/editors/sublime/4/common.nix
@@ -3,12 +3,15 @@
   dev ? false,
   aarch64sha256,
   x64sha256,
+  macSha256,
 }:
 
 {
   config,
   fetchurl,
   stdenv,
+  stdenvNoCC,
+  unzip,
   lib,
   libxtst,
   libx11,
@@ -44,10 +47,75 @@ let
   ];
   crashHandlerBinary = "crash_handler";
   downloadUrl =
-    arch: "https://download.sublimetext.com/sublime_text_build_${buildVersion}_${arch}.tar.xz";
+    arch: extension:
+    "https://download.sublimetext.com/sublime_text_build_${buildVersion}_${arch}.${extension}";
   versionUrl = "https://download.sublimetext.com/latest/${if dev then "dev" else "stable"}";
   versionFile = toString ./packages.nix;
 
+  sources = {
+    "aarch64-linux" = fetchurl {
+      url = downloadUrl "arm64" "tar.xz";
+      sha256 = aarch64sha256;
+    };
+    "x86_64-linux" = fetchurl {
+      url = downloadUrl "x64" "tar.xz";
+      sha256 = x64sha256;
+    };
+    "aarch64-darwin" = fetchurl {
+      url = downloadUrl "mac" "zip";
+      sha256 = macSha256;
+    };
+  };
+
+  updateScript =
+    sourceAttribute:
+    let
+      script = writeShellScript "${packageAttribute}-update-script" ''
+        set -o errexit
+        PATH=${
+          lib.makeBinPath [
+            common-updater-scripts
+            curl
+          ]
+        }
+
+        versionFile=$1
+        latestVersion=$(curl -s "${versionUrl}")
+
+        if [[ "${buildVersion}" = "$latestVersion" ]]; then
+            echo "The new version same as the old version."
+            exit 0
+        fi
+
+        for platform in ${lib.escapeShellArgs (builtins.attrNames sources)}; do
+            update-source-version "${sourceAttribute}" "$latestVersion" --ignore-same-version --file="$versionFile" --version-key=buildVersion --source-key="sources.$platform"
+        done
+      '';
+    in
+    [
+      script
+      versionFile
+    ];
+
+  meta = {
+    description = "Sophisticated text editor for code, markup and prose";
+    homepage = "https://www.sublimetext.com/";
+    maintainers = with lib.maintainers; [
+      jtojnar
+      wmertens
+      demin-dmitriy
+      zimbatm
+    ];
+    mainProgram = "subl";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+  };
+
   neededLibraries = [
     libx11
     libxtst
@@ -127,99 +195,81 @@ let
     '';
 
     passthru = {
-      sources = {
-        "aarch64-linux" = fetchurl {
-          url = downloadUrl "arm64";
-          sha256 = aarch64sha256;
-        };
-        "x86_64-linux" = fetchurl {
-          url = downloadUrl "x64";
-          sha256 = x64sha256;
-        };
-      };
+      inherit sources;
     };
   });
 in
-stdenv.mkDerivation (finalAttrs: {
-  pname = pnameBase;
-  version = buildVersion;
+if stdenv.hostPlatform.isDarwin then
+  stdenvNoCC.mkDerivation {
+    pname = pnameBase;
+    version = buildVersion;
 
-  dontUnpack = true;
+    src = sources.${stdenv.hostPlatform.system};
 
-  nativeBuildInputs = [
-    makeWrapper
-  ];
+    nativeBuildInputs = [ unzip ];
 
-  installPhase = ''
-    mkdir -p "$out/bin"
-    makeWrapper "${binaryPackage}/${primaryBinary}" "$out/bin/${primaryBinary}"
-  ''
-  + builtins.concatStringsSep "" (
-    map (binaryAlias: "ln -s $out/bin/${primaryBinary} $out/bin/${binaryAlias}\n") primaryBinaryAliases
-  )
-  + ''
-    mkdir -p "$out/share/applications"
-
-    substitute \
-      "${binaryPackage}/${primaryBinary}.desktop" \
-      "$out/share/applications/${primaryBinary}.desktop" \
-      --replace-fail "/opt/${primaryBinary}/${primaryBinary}" "${primaryBinary}"
-
-    for directory in ${binaryPackage}/Icon/*; do
-      size=$(basename $directory)
-      mkdir -p "$out/share/icons/hicolor/$size/apps"
-      ln -s ${binaryPackage}/Icon/$size/* $out/share/icons/hicolor/$size/apps
-    done
-  '';
-
-  passthru = {
-    unwrapped = binaryPackage;
-
-    updateScript =
-      let
-        script = writeShellScript "${packageAttribute}-update-script" ''
-          set -o errexit
-          PATH=${
-            lib.makeBinPath [
-              common-updater-scripts
-              curl
-            ]
-          }
-
-          versionFile=$1
-          latestVersion=$(curl -s "${versionUrl}")
-
-          if [[ "${buildVersion}" = "$latestVersion" ]]; then
-              echo "The new version same as the old version."
-              exit 0
-          fi
-
-          for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
-              update-source-version "${packageAttribute}".unwrapped "$latestVersion" --ignore-same-version --file="$versionFile" --version-key=buildVersion --source-key="sources.$platform"
-          done
-        '';
-      in
-      [
-        script
-        versionFile
-      ];
-  };
+    dontUnpack = true;
+    # Keep the upstream Mach-O binaries unchanged.
+    dontFixup = true;
 
-  meta = {
-    description = "Sophisticated text editor for code, markup and prose";
-    homepage = "https://www.sublimetext.com/";
-    maintainers = with lib.maintainers; [
-      jtojnar
-      wmertens
-      demin-dmitriy
-      zimbatm
-    ];
-    mainProgram = "subl";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications" "$out/bin"
+      unzip -q "$src" -d "$out/Applications" -x '*/._*' '__MACOSX/*'
+
+      ln -s "$out/Applications/Sublime Text.app/Contents/SharedSupport/bin/subl" "$out/bin/subl"
+
+      runHook postInstall
+    '';
+
+    passthru = {
+      inherit sources;
+      updateScript = updateScript packageAttribute;
+    };
+
+    meta = meta // {
+      mainDarwinApp = "Sublime Text.app";
+    };
+  }
+else
+  stdenv.mkDerivation (finalAttrs: {
+    pname = pnameBase;
+    version = buildVersion;
+
+    dontUnpack = true;
+
+    nativeBuildInputs = [
+      makeWrapper
     ];
-  };
-})
+
+    installPhase = ''
+      mkdir -p "$out/bin"
+      makeWrapper "${binaryPackage}/${primaryBinary}" "$out/bin/${primaryBinary}"
+    ''
+    + builtins.concatStringsSep "" (
+      map (binaryAlias: "ln -s $out/bin/${primaryBinary} $out/bin/${binaryAlias}\n") primaryBinaryAliases
+    )
+    + ''
+      mkdir -p "$out/share/applications"
+
+      substitute \
+        "${binaryPackage}/${primaryBinary}.desktop" \
+        "$out/share/applications/${primaryBinary}.desktop" \
+        --replace-fail "/opt/${primaryBinary}/${primaryBinary}" "${primaryBinary}"
+
+      for directory in ${binaryPackage}/Icon/*; do
+        size=$(basename $directory)
+        mkdir -p "$out/share/icons/hicolor/$size/apps"
+        ln -s ${binaryPackage}/Icon/$size/* $out/share/icons/hicolor/$size/apps
+      done
+    '';
+
+    passthru = {
+      unwrapped = binaryPackage;
+
+      updateScript = updateScript "${packageAttribute}.unwrapped";
+    };
+
+    inherit meta;
+  })
diff --git a/pkgs/applications/editors/sublime/4/packages.nix b/pkgs/applications/editors/sublime/4/packages.nix
index 2eec00b1c852..4d5eac2df21e 100644
--- a/pkgs/applications/editors/sublime/4/packages.nix
+++ b/pkgs/applications/editors/sublime/4/packages.nix
@@ -8,6 +8,7 @@ in
     buildVersion = "4215";
     x64sha256 = "wVP0GNOrJrkOzOjAKoLk6WECXtemX34lBgpUV9Q+iNk=";
     aarch64sha256 = "0xRmWkJy8zVRUDQyNyo0UW27WpoS3OKkcELBlC9m7nk=";
+    macSha256 = "oCY/NmYPE5gbslsF6WhoFCnOX2cTSHbNkDL/qC4ZBNU=";
   } { };
 
   sublime4-dev = common {
@@ -15,5 +16,6 @@ in
     dev = true;
     x64sha256 = "AA6ZsWNXs6J4JXI0tbJPDoAhoN8Jj58jhD0hLnTEFNI=";
     aarch64sha256 = "oz9Y7JgQEQskPF23bw6LfBMi0Rke8DDOok0H4ZD+uS0=";
+    macSha256 = "1Y4fJtaqXLfutUU73tj/XBYoa4ZU4Xb4+EsEaJw7dBY=";
   } { };
 }
