From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/55] nota: migrate to pkgs/by-name
Date: Fri, 12 Sep 2025 07:46:28 +0000
Message-ID: <442290.patch.6a0ccedf215e@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/6a0ccedf215e33e54f6f5a818e769e13296c9d23
X-GitHub-Login: marcusramberg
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
index aaf1618c731d..6a73e735c627 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14396,8 +14396,6 @@ with pkgs;
 
   liblapack = lapack-reference;
 
-  nota = haskellPackages.callPackage ../applications/science/math/nota { };
-
   notus-scanner = with python3Packages; toPythonApplication notus-scanner;
 
   openblas = callPackage ../development/libraries/science/math/openblas {
