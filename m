From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clooj: migrate to by-name
Date: Tue, 30 Dec 2025 18:55:12 +0000
Message-ID: <475375.patch.022e99e76765@nixpkgs.nixlore.dev>
In-Reply-To: <475375@nixpkgs.nixlore.dev>
References: <475375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475375/commits/022e99e767658bb3e0276d9bf32c0b4fbc59598d
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clooj/package.nix             | 37 +++++++++++++++++++
 .../interpreters/clojure/clooj.nix            | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/cl/clooj/package.nix
 delete mode 100644 pkgs/development/interpreters/clojure/clooj.nix

diff --git a/pkgs/by-name/cl/clooj/package.nix b/pkgs/by-name/cl/clooj/package.nix
new file mode 100644
index 000000000000..d723a12be424
--- /dev/null
+++ b/pkgs/by-name/cl/clooj/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jre,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clooj";
+  version = "0.4.4";
+
+  jar = fetchurl {
+    # mirrored as original mediafire.com source does not work without user interaction
+    url = "https://archive.org/download/clooj-${version}-standalone/clooj-${version}-standalone.jar";
+    sha256 = "0hbc29bg2a86rm3sx9kvj7h7db9j0kbnrb706wsfiyk3zi3bavnd";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/share/java
+    ln -s $jar $out/share/java/clooj.jar
+    makeWrapper ${jre}/bin/java $out/bin/clooj --add-flags "-jar $out/share/java/clooj.jar"
+  '';
+
+  meta = {
+    description = "Lightweight IDE for Clojure";
+    mainProgram = "clooj";
+    homepage = "https://github.com/arthuredelstein/clooj";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/interpreters/clojure/clooj.nix b/pkgs/development/interpreters/clojure/clooj.nix
deleted file mode 100644
index d723a12be424..000000000000
--- a/pkgs/development/interpreters/clojure/clooj.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  jre,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "clooj";
-  version = "0.4.4";
-
-  jar = fetchurl {
-    # mirrored as original mediafire.com source does not work without user interaction
-    url = "https://archive.org/download/clooj-${version}-standalone/clooj-${version}-standalone.jar";
-    sha256 = "0hbc29bg2a86rm3sx9kvj7h7db9j0kbnrb706wsfiyk3zi3bavnd";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/share/java
-    ln -s $jar $out/share/java/clooj.jar
-    makeWrapper ${jre}/bin/java $out/bin/clooj --add-flags "-jar $out/share/java/clooj.jar"
-  '';
-
-  meta = {
-    description = "Lightweight IDE for Clojure";
-    mainProgram = "clooj";
-    homepage = "https://github.com/arthuredelstein/clooj";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 200bb64670e8..25b3fab9f79d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5360,8 +5360,6 @@ with pkgs;
     jdk = jdk21;
   };
 
-  clooj = callPackage ../development/interpreters/clojure/clooj.nix { };
-
   dhall = haskell.lib.compose.justStaticExecutables haskellPackages.dhall;
 
   dhall-bash = haskell.lib.compose.justStaticExecutables haskellPackages.dhall-bash;
