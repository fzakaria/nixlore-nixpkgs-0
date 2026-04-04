From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boomerang: migrate to by-name
Date: Sat, 04 Apr 2026 14:08:09 +0000
Message-ID: <506637.patch.f957c8396800@nixpkgs.nixlore.dev>
In-Reply-To: <506637@nixpkgs.nixlore.dev>
References: <506637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506637/commits/f957c8396800f40b26c14c450340deb45472979f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boomerang/package.nix        | 56 +++++++++++++++++++
 pkgs/development/tools/boomerang/default.nix | 57 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 56 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/bo/boomerang/package.nix
 delete mode 100644 pkgs/development/tools/boomerang/default.nix

diff --git a/pkgs/by-name/bo/boomerang/package.nix b/pkgs/by-name/bo/boomerang/package.nix
new file mode 100644
index 000000000000..d4ae2f74346e
--- /dev/null
+++ b/pkgs/by-name/bo/boomerang/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  qt5,
+  capstone,
+  bison,
+  flex,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "boomerang";
+  version = "0.5.2";
+  # NOTE: When bumping version beyond 0.5.2, you likely need to remove
+  #       the cstdint.patch below. The patch does a fix that has already
+  #       been done upstream but is not yet part of a release
+
+  src = fetchFromGitHub {
+    owner = "BoomerangDecompiler";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0xncdp0z8ry4lkzmvbj5d7hlzikivghpwicgywlv47spgh8ny0ix";
+  };
+
+  # Boomerang usually compiles with -Werror but has not been updated for newer
+  # compilers. Disable -Werror for now. Consider trying to remove this when
+  # updating this derivation.
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
+
+  nativeBuildInputs = [
+    cmake
+    bison
+    flex
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qt5.qtbase
+    capstone
+  ];
+  patches = [
+    (fetchpatch {
+      name = "include-missing-cstdint.patch";
+      url = "https://github.com/BoomerangDecompiler/boomerang/commit/3342b0eac6b7617d9913226c06c1470820593e74.patch";
+      sha256 = "sha256-941IydcV3mqj7AWvXTM6GePW5VgawEcL0wrBCXqeWvc=";
+    })
+  ];
+
+  meta = {
+    homepage = "https://github.com/BoomerangDecompiler/boomerang";
+    license = lib.licenses.bsd3;
+    description = "General, open source, retargetable decompiler";
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/tools/boomerang/default.nix b/pkgs/development/tools/boomerang/default.nix
deleted file mode 100644
index 8b1fd0e3b229..000000000000
--- a/pkgs/development/tools/boomerang/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  qtbase,
-  capstone,
-  bison,
-  flex,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "boomerang";
-  version = "0.5.2";
-  # NOTE: When bumping version beyond 0.5.2, you likely need to remove
-  #       the cstdint.patch below. The patch does a fix that has already
-  #       been done upstream but is not yet part of a release
-
-  src = fetchFromGitHub {
-    owner = "BoomerangDecompiler";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0xncdp0z8ry4lkzmvbj5d7hlzikivghpwicgywlv47spgh8ny0ix";
-  };
-
-  # Boomerang usually compiles with -Werror but has not been updated for newer
-  # compilers. Disable -Werror for now. Consider trying to remove this when
-  # updating this derivation.
-  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
-
-  nativeBuildInputs = [
-    cmake
-    bison
-    flex
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    capstone
-  ];
-  patches = [
-    (fetchpatch {
-      name = "include-missing-cstdint.patch";
-      url = "https://github.com/BoomerangDecompiler/boomerang/commit/3342b0eac6b7617d9913226c06c1470820593e74.patch";
-      sha256 = "sha256-941IydcV3mqj7AWvXTM6GePW5VgawEcL0wrBCXqeWvc=";
-    })
-  ];
-
-  meta = {
-    homepage = "https://github.com/BoomerangDecompiler/boomerang";
-    license = lib.licenses.bsd3;
-    description = "General, open source, retargetable decompiler";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30cc67350b58..df02d9cf0d0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1622,8 +1622,6 @@ with pkgs;
   bogofilter-sqlite = bogofilter.override { database = sqlite; };
   bogofilter-db = bogofilter.override { database = db; };
 
-  boomerang = libsForQt5.callPackage ../development/tools/boomerang { };
-
   bozohttpd-minimal = bozohttpd.override { minimal = true; };
 
   cabal2nix-unwrapped = haskell.lib.compose.justStaticExecutables (
