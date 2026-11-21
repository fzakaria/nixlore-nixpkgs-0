From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] squirrel-sql: migrate to by-name
Date: Sat, 21 Nov 2026 16:00:11 +0000
Message-ID: <591370.patch.93541c69c0ee@nixpkgs.nixlore.dev>
In-Reply-To: <591370@nixpkgs.nixlore.dev>
References: <591370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591370/commits/93541c69c0ee1275f0638200699eeca2e1a7baaf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squirrel-sql/package.nix      | 97 +++++++++++++++++++
 .../tools/database/squirrel-sql/default.nix   | 97 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 97 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/sq/squirrel-sql/package.nix
 delete mode 100644 pkgs/development/tools/database/squirrel-sql/default.nix

diff --git a/pkgs/by-name/sq/squirrel-sql/package.nix b/pkgs/by-name/sq/squirrel-sql/package.nix
new file mode 100644
index 000000000000..4e953a73a295
--- /dev/null
+++ b/pkgs/by-name/sq/squirrel-sql/package.nix
@@ -0,0 +1,97 @@
+# To enable specific database drivers, override this derivation and pass the
+# driver packages in the drivers argument (e.g. mysql_jdbc, postgresql_jdbc).
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeDesktopItem,
+  makeWrapper,
+  unzip,
+  jre,
+  jtds_jdbc,
+  mssql_jdbc,
+  mysql_jdbc,
+  postgresql_jdbc,
+  drivers ? [
+    jtds_jdbc
+    mssql_jdbc
+    mysql_jdbc
+    postgresql_jdbc
+  ],
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "squirrel-sql";
+  version = "5.1.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/squirrel-sql/1-stable/${finalAttrs.version}-plainzip/squirrelsql-${finalAttrs.version}-standard.zip";
+    hash = "sha256-aYwA2TRXI74s1BXfhlatBqPzC1xCfEqTe/yK8DCMo4E=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+  buildInputs = [ jre ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    unzip ${finalAttrs.src}
+    runHook postUnpack
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    cd squirrelsql-${finalAttrs.version}-standard
+    chmod +x squirrel-sql.sh
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/squirrel-sql
+    cp -r . $out/share/squirrel-sql
+
+    mkdir -p $out/bin
+    cp=""
+    for pkg in ${builtins.concatStringsSep " " drivers}; do
+      if test -n "$cp"; then
+        cp="$cp:"
+      fi
+      cp="$cp"$(echo $pkg/share/java/*.jar | tr ' ' :)
+    done
+    makeWrapper $out/share/squirrel-sql/squirrel-sql.sh $out/bin/squirrel-sql \
+      --set CLASSPATH "$cp" \
+      --set JAVA_HOME "${jre}"
+    # Make sure above `CLASSPATH` gets picked up
+    substituteInPlace $out/share/squirrel-sql/squirrel-sql.sh --replace "-cp \"\$CP\"" "-cp \"\$CLASSPATH:\$CP\""
+
+    mkdir -p $out/share/icons/hicolor/32x32/apps
+    ln -s $out/share/squirrel-sql/icons/acorn.png \
+      $out/share/icons/hicolor/32x32/apps/squirrel-sql.png
+    ln -s ${finalAttrs.desktopItem}/share/applications $out/share
+
+    runHook postInstall
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "squirrel-sql";
+    exec = "squirrel-sql";
+    comment = finalAttrs.meta.description;
+    desktopName = "SQuirreL SQL";
+    genericName = "SQL Client";
+    categories = [ "Development" ];
+    icon = "squirrel-sql";
+  };
+
+  meta = {
+    description = "Universal SQL Client";
+    mainProgram = "squirrel-sql";
+    homepage = "http://squirrel-sql.sourceforge.net/";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
deleted file mode 100644
index 4e953a73a295..000000000000
--- a/pkgs/development/tools/database/squirrel-sql/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-# To enable specific database drivers, override this derivation and pass the
-# driver packages in the drivers argument (e.g. mysql_jdbc, postgresql_jdbc).
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeDesktopItem,
-  makeWrapper,
-  unzip,
-  jre,
-  jtds_jdbc,
-  mssql_jdbc,
-  mysql_jdbc,
-  postgresql_jdbc,
-  drivers ? [
-    jtds_jdbc
-    mssql_jdbc
-    mysql_jdbc
-    postgresql_jdbc
-  ],
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "squirrel-sql";
-  version = "5.1.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/squirrel-sql/1-stable/${finalAttrs.version}-plainzip/squirrelsql-${finalAttrs.version}-standard.zip";
-    hash = "sha256-aYwA2TRXI74s1BXfhlatBqPzC1xCfEqTe/yK8DCMo4E=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    unzip
-  ];
-  buildInputs = [ jre ];
-
-  unpackPhase = ''
-    runHook preUnpack
-    unzip ${finalAttrs.src}
-    runHook postUnpack
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-    cd squirrelsql-${finalAttrs.version}-standard
-    chmod +x squirrel-sql.sh
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/squirrel-sql
-    cp -r . $out/share/squirrel-sql
-
-    mkdir -p $out/bin
-    cp=""
-    for pkg in ${builtins.concatStringsSep " " drivers}; do
-      if test -n "$cp"; then
-        cp="$cp:"
-      fi
-      cp="$cp"$(echo $pkg/share/java/*.jar | tr ' ' :)
-    done
-    makeWrapper $out/share/squirrel-sql/squirrel-sql.sh $out/bin/squirrel-sql \
-      --set CLASSPATH "$cp" \
-      --set JAVA_HOME "${jre}"
-    # Make sure above `CLASSPATH` gets picked up
-    substituteInPlace $out/share/squirrel-sql/squirrel-sql.sh --replace "-cp \"\$CP\"" "-cp \"\$CLASSPATH:\$CP\""
-
-    mkdir -p $out/share/icons/hicolor/32x32/apps
-    ln -s $out/share/squirrel-sql/icons/acorn.png \
-      $out/share/icons/hicolor/32x32/apps/squirrel-sql.png
-    ln -s ${finalAttrs.desktopItem}/share/applications $out/share
-
-    runHook postInstall
-  '';
-
-  desktopItem = makeDesktopItem {
-    name = "squirrel-sql";
-    exec = "squirrel-sql";
-    comment = finalAttrs.meta.description;
-    desktopName = "SQuirreL SQL";
-    genericName = "SQL Client";
-    categories = [ "Development" ];
-    icon = "squirrel-sql";
-  };
-
-  meta = {
-    description = "Universal SQL Client";
-    mainProgram = "squirrel-sql";
-    homepage = "http://squirrel-sql.sourceforge.net/";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e923862b36f..91e9cb19efee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3776,8 +3776,6 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  squirrel-sql = callPackage ../development/tools/database/squirrel-sql { };
-
   swiftPackages = recurseIntoAttrs (callPackage ./swift-packages.nix { });
   inherit (swiftPackages)
     fetchSwiftPMDeps
