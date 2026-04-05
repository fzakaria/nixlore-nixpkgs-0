From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grails: migrate to by-name
Date: Sun, 05 Apr 2026 19:06:21 +0000
Message-ID: <507031.patch.0a08dd15c3f4@nixpkgs.nixlore.dev>
In-Reply-To: <507031@nixpkgs.nixlore.dev>
References: <507031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507031/commits/0a08dd15c3f4e58accb0f75907d2294823811161
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - switch from jdk to grailsJdk to avoid callPackage silently injecting jdk when jdk is null.
---
 pkgs/by-name/gr/grails/package.nix      | 70 +++++++++++++++++++++++++
 pkgs/development/web/grails/default.nix | 69 ------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 70 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/gr/grails/package.nix
 delete mode 100644 pkgs/development/web/grails/default.nix

diff --git a/pkgs/by-name/gr/grails/package.nix b/pkgs/by-name/gr/grails/package.nix
new file mode 100644
index 000000000000..515442f90456
--- /dev/null
+++ b/pkgs/by-name/gr/grails/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  # Renamed from 'jdk' to avoid callPackage auto-injecting pkgs.jdk.
+  # If grailsJdk is null, require JAVA_HOME in runtime environment,
+  # else store JAVA_HOME=${grailsJdk.home} into grails.
+  grailsJdk ? null,
+  coreutils,
+  ncurses,
+  gnused,
+  gnugrep, # for purity
+}:
+
+let
+  binpath = lib.makeBinPath (
+    [
+      coreutils
+      ncurses
+      gnused
+      gnugrep
+    ]
+    ++ lib.optional (grailsJdk != null) grailsJdk
+  );
+in
+stdenv.mkDerivation rec {
+  pname = "grails";
+  version = "7.0.0-M3";
+
+  src = fetchurl {
+    url = "https://github.com/grails/grails-core/releases/download/v${version}/grails-${version}.zip";
+    sha256 = "sha256-BM3fxmf86o+Ob63bE9aSCBh2MlkIS4AsYj7CZr/PVWU=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -vr . "$out"
+    # Remove (for now) uneeded Windows .bat files
+    rm -f "$out"/bin/*.bat
+    # Improve purity
+    sed -i -e '2iPATH=${binpath}:\$PATH' "$out"/bin/grails
+  ''
+  + lib.optionalString (grailsJdk != null) ''
+    # Inject JDK path into grails
+    sed -i -e '2iJAVA_HOME=${grailsJdk.home}' "$out"/bin/grails
+  '';
+
+  preferLocalBuild = true;
+
+  meta = {
+    description = "Full stack, web application framework for the JVM";
+    mainProgram = "grails";
+    longDescription = ''
+      Grails is an Open Source, full stack, web application framework for the
+      JVM. It takes advantage of the Groovy programming language and convention
+      over configuration to provide a productive and stream-lined development
+      experience.
+    '';
+    homepage = "https://grails.org/";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/development/web/grails/default.nix b/pkgs/development/web/grails/default.nix
deleted file mode 100644
index 1747917d053b..000000000000
--- a/pkgs/development/web/grails/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  # If jdk is null, require JAVA_HOME in runtime environment, else store
-  # JAVA_HOME=${jdk.home} into grails.
-  jdk ? null,
-  coreutils,
-  ncurses,
-  gnused,
-  gnugrep, # for purity
-}:
-
-let
-  binpath = lib.makeBinPath (
-    [
-      coreutils
-      ncurses
-      gnused
-      gnugrep
-    ]
-    ++ lib.optional (jdk != null) jdk
-  );
-in
-stdenv.mkDerivation rec {
-  pname = "grails";
-  version = "7.0.0-M3";
-
-  src = fetchurl {
-    url = "https://github.com/grails/grails-core/releases/download/v${version}/grails-${version}.zip";
-    sha256 = "sha256-BM3fxmf86o+Ob63bE9aSCBh2MlkIS4AsYj7CZr/PVWU=";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p "$out"
-    cp -vr . "$out"
-    # Remove (for now) uneeded Windows .bat files
-    rm -f "$out"/bin/*.bat
-    # Improve purity
-    sed -i -e '2iPATH=${binpath}:\$PATH' "$out"/bin/grails
-  ''
-  + lib.optionalString (jdk != null) ''
-    # Inject JDK path into grails
-    sed -i -e '2iJAVA_HOME=${jdk.home}' "$out"/bin/grails
-  '';
-
-  preferLocalBuild = true;
-
-  meta = {
-    description = "Full stack, web application framework for the JVM";
-    mainProgram = "grails";
-    longDescription = ''
-      Grails is an Open Source, full stack, web application framework for the
-      JVM. It takes advantage of the Groovy programming language and convention
-      over configuration to provide a productive and stream-lined development
-      experience.
-    '';
-    homepage = "https://grails.org/";
-    license = lib.licenses.asl20;
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.bjornfor ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b74acf1f8d7..22d8531a36ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2541,8 +2541,6 @@ with pkgs;
 
   gprof2dot = with python3Packages; toPythonApplication gprof2dot;
 
-  grails = callPackage ../development/web/grails { jdk = null; };
-
   graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
 
   inherit
