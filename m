From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nota: migrate to pkgs/by-name
Date: Sun, 07 Sep 2025 03:44:23 +0000
Message-ID: <440815.patch.ff0db11ae7ff@nixpkgs.nixlore.dev>
In-Reply-To: <440815@nixpkgs.nixlore.dev>
References: <440815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440815/commits/ff0db11ae7ffffa93988929ddefd0d084a634987
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/nota/default.nix             | 46 -------------------
 pkgs/by-name/no/nota/package.nix              | 45 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/science/math/nota/default.nix
 create mode 100644 pkgs/by-name/no/nota/package.nix

diff --git a/pkgs/applications/science/math/nota/default.nix b/pkgs/applications/science/math/nota/default.nix
deleted file mode 100644
index 10a6ec30cb33..000000000000
--- a/pkgs/applications/science/math/nota/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  mkDerivation,
-  haskellPackages,
-  fetchurl,
-  lib,
-}:
-
-mkDerivation rec {
-  pname = "nota";
-  version = "1.0";
-
-  # Can't use fetchFromGitLab since codes.kary.us doesn't support https
-  src = fetchurl {
-    url = "http://codes.kary.us/nota/nota/-/archive/V${version}/nota-V${version}.tar.bz2";
-    sha256 = "0bbs6bm9p852hvqadmqs428ir7m65h2prwyma238iirv42pk04v8";
-  };
-
-  postUnpack = ''
-    export sourceRoot=$sourceRoot/source
-  '';
-
-  isLibrary = false;
-  isExecutable = true;
-
-  libraryHaskellDepends = with haskellPackages; [
-    base
-    bytestring
-    array
-    split
-    scientific
-    parsec
-    ansi-terminal
-    regex-compat
-    containers
-    terminal-size
-    numbers
-    text
-    time
-  ];
-
-  description = "Most beautiful command line calculator";
-  homepage = "https://kary.us/nota";
-  license = lib.licenses.mpl20;
-  maintainers = [ ];
-  mainProgram = "nota";
-}
diff --git a/pkgs/by-name/no/nota/package.nix b/pkgs/by-name/no/nota/package.nix
new file mode 100644
index 000000000000..c955da64ab06
--- /dev/null
+++ b/pkgs/by-name/no/nota/package.nix
@@ -0,0 +1,45 @@
+{
+  haskellPackages,
+  fetchurl,
+  lib,
+}:
+
+haskellPackages.mkDerivation rec {
+  pname = "nota";
+  version = "1.0";
+
+  # Can't use fetchFromGitLab since codes.kary.us doesn't support https
+  src = fetchurl {
+    url = "http://codes.kary.us/nota/nota/-/archive/V${version}/nota-V${version}.tar.bz2";
+    sha256 = "0bbs6bm9p852hvqadmqs428ir7m65h2prwyma238iirv42pk04v8";
+  };
+
+  postUnpack = ''
+    export sourceRoot=$sourceRoot/source
+  '';
+
+  isLibrary = false;
+  isExecutable = true;
+
+  libraryHaskellDepends = with haskellPackages; [
+    base
+    bytestring
+    array
+    split
+    scientific
+    parsec
+    ansi-terminal
+    regex-compat
+    containers
+    terminal-size
+    numbers
+    text
+    time
+  ];
+
+  description = "Most beautiful command line calculator";
+  homepage = "https://kary.us/nota";
+  license = lib.licenses.mpl20;
+  maintainers = [ ];
+  mainProgram = "nota";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 799482bf9c0f..8429f7b30f17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14464,8 +14464,6 @@ with pkgs;
 
   liblapack = lapack-reference;
 
-  nota = haskellPackages.callPackage ../applications/science/math/nota { };
-
   notus-scanner = with python3Packages; toPythonApplication notus-scanner;
 
   openblas = callPackage ../development/libraries/science/math/openblas {
