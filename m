From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fasm: migrate to by-name
Date: Fri, 27 Nov 2026 14:37:52 +0000
Message-ID: <594204.patch.bb533f6aedab@nixpkgs.nixlore.dev>
In-Reply-To: <594204@nixpkgs.nixlore.dev>
References: <594204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594204/commits/bb533f6aedabe1bace6c2db61617a379031a7642
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fasm/package.nix            | 41 +++++++++++++++++++++
 pkgs/development/compilers/fasm/default.nix | 40 --------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 41 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/fa/fasm/package.nix
 delete mode 100644 pkgs/development/compilers/fasm/default.nix

diff --git a/pkgs/by-name/fa/fasm/package.nix b/pkgs/by-name/fa/fasm/package.nix
new file mode 100644
index 000000000000..b9f43370bf5a
--- /dev/null
+++ b/pkgs/by-name/fa/fasm/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fasm-bin,
+  isx86_64 ? stdenv.hostPlatform.isx86_64,
+  pkgsi686Linux,
+  # Run the updater with native tools rather than the 32-bit bootstrap tools.
+  updateScript ? fasm-bin.updateScript,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation {
+  inherit (pkgsi686Linux.fasm-bin) version src meta;
+
+  pname = "fasm";
+
+  nativeBuildInputs = [ pkgsi686Linux.fasm-bin ];
+
+  buildPhase = ''
+    fasm source/linux${lib.optionalString isx86_64 "/x64"}/fasm.asm fasm
+    for tool in listing prepsrc symbols; do
+      fasm tools/libc/$tool.asm
+      cc -o tools/libc/fasm-$tool tools/libc/$tool.o
+    done
+  '';
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  installPhase = ''
+    install -Dt $out/bin fasm tools/libc/fasm-*
+
+    docs=$doc/share/doc/fasm
+    mkdir -p $docs
+    cp -r examples/ *.txt tools/fas.txt $docs
+    cp tools/readme.txt $docs/tools.txt
+  '';
+
+  passthru = { inherit updateScript; };
+}
diff --git a/pkgs/development/compilers/fasm/default.nix b/pkgs/development/compilers/fasm/default.nix
deleted file mode 100644
index ee43da001cc9..000000000000
--- a/pkgs/development/compilers/fasm/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  stdenv,
-  lib,
-  fasm-bin,
-  isx86_64,
-  # Run the updater with native tools rather than the 32-bit bootstrap tools.
-  updateScript ? fasm-bin.updateScript,
-}:
-
-stdenv.mkDerivation {
-  inherit (fasm-bin) version src meta;
-
-  pname = "fasm";
-
-  nativeBuildInputs = [ fasm-bin ];
-
-  buildPhase = ''
-    fasm source/linux${lib.optionalString isx86_64 "/x64"}/fasm.asm fasm
-    for tool in listing prepsrc symbols; do
-      fasm tools/libc/$tool.asm
-      cc -o tools/libc/fasm-$tool tools/libc/$tool.o
-    done
-  '';
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  installPhase = ''
-    install -Dt $out/bin fasm tools/libc/fasm-*
-
-    docs=$doc/share/doc/fasm
-    mkdir -p $docs
-    cp -r examples/ *.txt tools/fas.txt $docs
-    cp tools/readme.txt $docs/tools.txt
-  '';
-
-  passthru = { inherit updateScript; };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d01d2b9643b..2352a411ff2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2837,8 +2837,6 @@ with pkgs;
 
   elmPackages = recurseIntoAttrs (callPackage ../development/compilers/elm { });
 
-  fasm = pkgsi686Linux.callPackage ../development/compilers/fasm { };
-
   filecheck = with python3Packages; toPythonApplication filecheck;
 
   flutterPackages-bin = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
