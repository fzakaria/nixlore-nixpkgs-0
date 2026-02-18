From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] apache-jena: move to pkgs/by-name
Date: Wed, 18 Feb 2026 23:03:45 +0000
Message-ID: <491903.patch.6121af8f9a74@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/6121af8f9a748215683f99a2af2b31b968471e0f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ap/apache-jena/package.nix   | 33 +++++++++++++++++++++++
 pkgs/servers/nosql/apache-jena/binary.nix | 33 -----------------------
 pkgs/top-level/all-packages.nix           |  4 ---
 3 files changed, 33 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ap/apache-jena/package.nix
 delete mode 100644 pkgs/servers/nosql/apache-jena/binary.nix

diff --git a/pkgs/by-name/ap/apache-jena/package.nix b/pkgs/by-name/ap/apache-jena/package.nix
new file mode 100644
index 000000000000..88b7ce1f7fe7
--- /dev/null
+++ b/pkgs/by-name/ap/apache-jena/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jre,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "apache-jena";
+  version = "6.0.0";
+  src = fetchurl {
+    url = "mirror://apache/jena/binaries/apache-jena-${version}.tar.gz";
+    hash = "sha256-N8TPKExwUNdlrPB23/qQm08io/JHq3bDzVoCd8ot6VQ=";
+  };
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+  installPhase = ''
+    cp -r . "$out"
+    for i in "$out"/bin/*; do
+      wrapProgram "$i" --prefix "PATH" : "${jre}/bin/"
+    done
+  '';
+  meta = {
+    description = "RDF database";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.unix;
+    homepage = "https://jena.apache.org";
+    downloadPage = "https://archive.apache.org/dist/jena/binaries/";
+  };
+}
diff --git a/pkgs/servers/nosql/apache-jena/binary.nix b/pkgs/servers/nosql/apache-jena/binary.nix
deleted file mode 100644
index 1da0f478b46c..000000000000
--- a/pkgs/servers/nosql/apache-jena/binary.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  java,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "apache-jena";
-  version = "6.0.0";
-  src = fetchurl {
-    url = "mirror://apache/jena/binaries/apache-jena-${version}.tar.gz";
-    hash = "sha256-N8TPKExwUNdlrPB23/qQm08io/JHq3bDzVoCd8ot6VQ=";
-  };
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-  installPhase = ''
-    cp -r . "$out"
-    for i in "$out"/bin/*; do
-      wrapProgram "$i" --prefix "PATH" : "${java}/bin/"
-    done
-  '';
-  meta = {
-    description = "RDF database";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.unix;
-    homepage = "https://jena.apache.org";
-    downloadPage = "https://archive.apache.org/dist/jena/binaries/";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e0e53dcd89f..98f5206e9548 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8102,10 +8102,6 @@ with pkgs;
   };
   cassandra = cassandra_4;
 
-  apache-jena = callPackage ../servers/nosql/apache-jena/binary.nix {
-    java = jre;
-  };
-
   apache-jena-fuseki = callPackage ../servers/nosql/apache-jena/fuseki-binary.nix {
     java = jre;
   };
