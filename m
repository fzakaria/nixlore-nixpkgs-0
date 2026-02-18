From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] apache-jena-fuseki: move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:46 +0000
Message-ID: <491903.patch.8584972222b8@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/8584972222b859bfaa0c9b85eff554570bb6bbb9
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../ap/apache-jena-fuseki/basic-test.nix      | 28 ++++++++++
 .../by-name/ap/apache-jena-fuseki/package.nix | 55 +++++++++++++++++++
 .../nosql/apache-jena/fuseki-binary.nix       | 55 -------------------
 .../servers/nosql/apache-jena/fuseki-test.nix | 28 ----------
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 83 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/ap/apache-jena-fuseki/basic-test.nix
 create mode 100644 pkgs/by-name/ap/apache-jena-fuseki/package.nix
 delete mode 100644 pkgs/servers/nosql/apache-jena/fuseki-binary.nix
 delete mode 100644 pkgs/servers/nosql/apache-jena/fuseki-test.nix

diff --git a/pkgs/by-name/ap/apache-jena-fuseki/basic-test.nix b/pkgs/by-name/ap/apache-jena-fuseki/basic-test.nix
new file mode 100644
index 000000000000..af0991cb666d
--- /dev/null
+++ b/pkgs/by-name/ap/apache-jena-fuseki/basic-test.nix
@@ -0,0 +1,28 @@
+{
+  runCommand,
+  apache-jena-fuseki,
+  curl,
+}:
+runCommand "fuseki-test-${apache-jena-fuseki.name}"
+  {
+    nativeBuildInputs = [
+      curl
+      apache-jena-fuseki
+    ];
+  }
+  ''
+    export FUSEKI_BASE="$PWD/fuseki-base"
+    mkdir -p "$FUSEKI_BASE/db"
+    FUSEKI_ARGS="--update --loc=$FUSEKI_BASE/db /dataset" fuseki start
+    fuseki status
+    for i in $(seq 120); do
+        if  curl http://127.0.0.1:3030/dataset/data; then
+            break;
+        fi
+        sleep 1
+    done
+    curl -d 'update=insert+data+{+<test://subject>+<test://predicate>+<test://object>+}' http://127.0.0.1:3030/dataset/update > /dev/null
+    curl http://127.0.0.1:3030/dataset/data | grep -C999 'test://predicate'
+    curl -d 'query=select+?s+?p+?o+where+{+?s+?p+?o+.+}' http://127.0.0.1:3030/dataset/query | grep -C999 'test://predicate'
+    touch $out
+  ''
diff --git a/pkgs/by-name/ap/apache-jena-fuseki/package.nix b/pkgs/by-name/ap/apache-jena-fuseki/package.nix
new file mode 100644
index 000000000000..75d70a830dfc
--- /dev/null
+++ b/pkgs/by-name/ap/apache-jena-fuseki/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jre,
+  coreutils,
+  which,
+  makeWrapper,
+  # For the test
+  pkgs,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "apache-jena-fuseki";
+  version = "5.1.0";
+  src = fetchurl {
+    url = "mirror://apache/jena/binaries/apache-jena-fuseki-${version}.tar.gz";
+    hash = "sha256-GcwXcLVM2txPC+kkHjEIpqK9dTkQEN9Jkka0EaJRO7Q=";
+  };
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+  installPhase = ''
+    cp -r . "$out"
+    chmod +x $out/fuseki
+    ln -s "$out"/{fuseki-backup,fuseki-server,fuseki} "$out/bin"
+    for i in "$out"/bin/fuseki*; do
+      # It is necessary to set the default $FUSEKI_BASE directory to a writable location
+      # By default it points to $FUSEKI_HOME/run which is in the nix store
+      wrapProgram "$i" \
+        --prefix "PATH" : "${jre}/bin/:${coreutils}/bin:${which}/bin" \
+        --set-default "FUSEKI_HOME" "$out" \
+        --run "if [ -z \"\$FUSEKI_BASE\" ]; then export FUSEKI_BASE=\"\$HOME/.local/fuseki\" ; mkdir -p \"\$HOME/.local/fuseki\" ; fi" \
+        ;
+    done
+  '';
+  passthru = {
+    tests = {
+      basic-test = pkgs.callPackage ./basic-test.nix { };
+    };
+  };
+  meta = {
+    description = "SPARQL server";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    homepage = "https://jena.apache.org";
+    downloadPage = "https://archive.apache.org/dist/jena/binaries/";
+    mainProgram = "fuseki";
+  };
+}
diff --git a/pkgs/servers/nosql/apache-jena/fuseki-binary.nix b/pkgs/servers/nosql/apache-jena/fuseki-binary.nix
deleted file mode 100644
index 2c5aff4df692..000000000000
--- a/pkgs/servers/nosql/apache-jena/fuseki-binary.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  java,
-  coreutils,
-  which,
-  makeWrapper,
-  # For the test
-  pkgs,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "apache-jena-fuseki";
-  version = "5.1.0";
-  src = fetchurl {
-    url = "mirror://apache/jena/binaries/apache-jena-fuseki-${version}.tar.gz";
-    hash = "sha256-GcwXcLVM2txPC+kkHjEIpqK9dTkQEN9Jkka0EaJRO7Q=";
-  };
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-  installPhase = ''
-    cp -r . "$out"
-    chmod +x $out/fuseki
-    ln -s "$out"/{fuseki-backup,fuseki-server,fuseki} "$out/bin"
-    for i in "$out"/bin/fuseki*; do
-      # It is necessary to set the default $FUSEKI_BASE directory to a writable location
-      # By default it points to $FUSEKI_HOME/run which is in the nix store
-      wrapProgram "$i" \
-        --prefix "PATH" : "${java}/bin/:${coreutils}/bin:${which}/bin" \
-        --set-default "FUSEKI_HOME" "$out" \
-        --run "if [ -z \"\$FUSEKI_BASE\" ]; then export FUSEKI_BASE=\"\$HOME/.local/fuseki\" ; mkdir -p \"\$HOME/.local/fuseki\" ; fi" \
-        ;
-    done
-  '';
-  passthru = {
-    tests = {
-      basic-test = pkgs.callPackage ./fuseki-test.nix { };
-    };
-  };
-  meta = {
-    description = "SPARQL server";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.all;
-    sourceProvenance = with lib.sourceTypes; [
-      binaryBytecode
-      binaryNativeCode
-    ];
-    homepage = "https://jena.apache.org";
-    downloadPage = "https://archive.apache.org/dist/jena/binaries/";
-    mainProgram = "fuseki";
-  };
-}
diff --git a/pkgs/servers/nosql/apache-jena/fuseki-test.nix b/pkgs/servers/nosql/apache-jena/fuseki-test.nix
deleted file mode 100644
index af0991cb666d..000000000000
--- a/pkgs/servers/nosql/apache-jena/fuseki-test.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  runCommand,
-  apache-jena-fuseki,
-  curl,
-}:
-runCommand "fuseki-test-${apache-jena-fuseki.name}"
-  {
-    nativeBuildInputs = [
-      curl
-      apache-jena-fuseki
-    ];
-  }
-  ''
-    export FUSEKI_BASE="$PWD/fuseki-base"
-    mkdir -p "$FUSEKI_BASE/db"
-    FUSEKI_ARGS="--update --loc=$FUSEKI_BASE/db /dataset" fuseki start
-    fuseki status
-    for i in $(seq 120); do
-        if  curl http://127.0.0.1:3030/dataset/data; then
-            break;
-        fi
-        sleep 1
-    done
-    curl -d 'update=insert+data+{+<test://subject>+<test://predicate>+<test://object>+}' http://127.0.0.1:3030/dataset/update > /dev/null
-    curl http://127.0.0.1:3030/dataset/data | grep -C999 'test://predicate'
-    curl -d 'query=select+?s+?p+?o+where+{+?s+?p+?o+.+}' http://127.0.0.1:3030/dataset/query | grep -C999 'test://predicate'
-    touch $out
-  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98f5206e9548..57b5898b98ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8102,10 +8102,6 @@ with pkgs;
   };
   cassandra = cassandra_4;
 
-  apache-jena-fuseki = callPackage ../servers/nosql/apache-jena/fuseki-binary.nix {
-    java = jre;
-  };
-
   inherit (callPackages ../servers/asterisk { })
     asterisk
     asterisk-stable
