From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] gams: migrate to by-name
Date: Thu, 05 Feb 2026 16:51:29 +0000
Message-ID: <487343.patch.e6cd1aa365e5@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/e6cd1aa365e54b39a3cee6dd5e40648f632d83ac
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gams/package.nix | 60 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/gams/default.nix | 60 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 60 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/ga/gams/package.nix
 delete mode 100644 pkgs/tools/misc/gams/default.nix

diff --git a/pkgs/by-name/ga/gams/package.nix b/pkgs/by-name/ga/gams/package.nix
new file mode 100644
index 000000000000..2ede57cfa086
--- /dev/null
+++ b/pkgs/by-name/ga/gams/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  file,
+  licenseFile ? null,
+  optgamsFile ? null,
+}:
+
+stdenv.mkDerivation rec {
+  version = "54.7.0";
+  pname = "gams";
+  src = fetchurl {
+    url = "https://d37drm4t2jghv5.cloudfront.net/distributions/${version}/linux/linux_x64_64_sfx.exe";
+    hash = "sha256-nLt8EdoLzlGCXD5nmFuxSSFKekFcjELCxjmgkZobS9I=";
+  };
+  unpackCmd = "unzip $src";
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [ file ];
+  dontBuild = true;
+
+  installPhase =
+    assert licenseFile != null;
+    ''
+      mkdir -p "$out/bin" "$out/share/gams"
+      cp -a * "$out/share/gams"
+
+      cp ${licenseFile} $out/share/gams/gamslice.txt
+    ''
+    + lib.optionalString (optgamsFile != null) ''
+      cp ${optgamsFile} $out/share/gams/optgams.def
+      ln -s $out/share/gams/optgams.def $out/bin/optgams.def
+    '';
+
+  postFixup = ''
+    for f in $out/share/gams/*; do
+      if [[ -x $f ]] && [[ -f $f ]] && [[ ! $f =~ .*\.so$ ]]; then
+        if patchelf \
+          --set-rpath "$out/share/gams" \
+          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $f; then
+          ln -s $f $out/bin/$(basename $f)
+        fi
+      fi
+    done
+  '';
+
+  meta = {
+    description = "General Algebraic Modeling System";
+    longDescription = ''
+      The General Algebraic Modeling System is a high-level modeling system for mathematical optimization.
+      GAMS is designed for modeling and solving linear, nonlinear, and mixed-integer optimization problems.
+    '';
+    homepage = "https://www.gams.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.Scriptkiddi ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/misc/gams/default.nix b/pkgs/tools/misc/gams/default.nix
deleted file mode 100644
index 2ede57cfa086..000000000000
--- a/pkgs/tools/misc/gams/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  file,
-  licenseFile ? null,
-  optgamsFile ? null,
-}:
-
-stdenv.mkDerivation rec {
-  version = "54.7.0";
-  pname = "gams";
-  src = fetchurl {
-    url = "https://d37drm4t2jghv5.cloudfront.net/distributions/${version}/linux/linux_x64_64_sfx.exe";
-    hash = "sha256-nLt8EdoLzlGCXD5nmFuxSSFKekFcjELCxjmgkZobS9I=";
-  };
-  unpackCmd = "unzip $src";
-  nativeBuildInputs = [ unzip ];
-  buildInputs = [ file ];
-  dontBuild = true;
-
-  installPhase =
-    assert licenseFile != null;
-    ''
-      mkdir -p "$out/bin" "$out/share/gams"
-      cp -a * "$out/share/gams"
-
-      cp ${licenseFile} $out/share/gams/gamslice.txt
-    ''
-    + lib.optionalString (optgamsFile != null) ''
-      cp ${optgamsFile} $out/share/gams/optgams.def
-      ln -s $out/share/gams/optgams.def $out/bin/optgams.def
-    '';
-
-  postFixup = ''
-    for f in $out/share/gams/*; do
-      if [[ -x $f ]] && [[ -f $f ]] && [[ ! $f =~ .*\.so$ ]]; then
-        if patchelf \
-          --set-rpath "$out/share/gams" \
-          --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $f; then
-          ln -s $f $out/bin/$(basename $f)
-        fi
-      fi
-    done
-  '';
-
-  meta = {
-    description = "General Algebraic Modeling System";
-    longDescription = ''
-      The General Algebraic Modeling System is a high-level modeling system for mathematical optimization.
-      GAMS is designed for modeling and solving linear, nonlinear, and mixed-integer optimization problems.
-    '';
-    homepage = "https://www.gams.com/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = [ lib.maintainers.Scriptkiddi ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5f0b765b809..8d9b1d974d13 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1311,8 +1311,6 @@ with pkgs;
 
   fluffychat-web = fluffychat.override { targetFlutterPlatform = "web"; };
 
-  gams = callPackage ../tools/misc/gams (config.gams or { });
-
   gancioPlugins = recurseIntoAttrs (callPackage ../by-name/ga/gancio/plugins.nix { });
 
   github-to-sqlite = with python3Packages; toPythonApplication github-to-sqlite;
