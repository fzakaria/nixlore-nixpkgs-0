From: "Alex Tunstall" <alex@tunstall.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.{compiler,packages}.microhs: Support cross
Date: Fri, 01 May 2026 01:08:43 +0000
Message-ID: <515258.patch.9a4ece92153b@nixpkgs.nixlore.dev>
In-Reply-To: <515258@nixpkgs.nixlore.dev>
References: <515258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515258/commits/9a4ece92153b97b7aacaae1e6cd334912d9a4a50
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/microhs/common.nix    |  1 +
 pkgs/development/compilers/microhs/stage1.nix    |  1 -
 pkgs/development/compilers/microhs/targets.conf  | 11 +++++++++++
 .../haskell-modules/microhs-builder.nix          | 16 ++++++++++++----
 4 files changed, 24 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/compilers/microhs/targets.conf

diff --git a/pkgs/development/compilers/microhs/common.nix b/pkgs/development/compilers/microhs/common.nix
index 36d65abb2b69..0a82c4f01b01 100644
--- a/pkgs/development/compilers/microhs/common.nix
+++ b/pkgs/development/compilers/microhs/common.nix
@@ -39,6 +39,7 @@ let
     # We delete them to be certain we are building from source
     postPatch = ''
       rm -r generated
+      cp ${./targets.conf} targets.conf
     '';
 
     doInstallCheck = true;
diff --git a/pkgs/development/compilers/microhs/stage1.nix b/pkgs/development/compilers/microhs/stage1.nix
index 625f1e05ac44..0e254baf6e87 100644
--- a/pkgs/development/compilers/microhs/stage1.nix
+++ b/pkgs/development/compilers/microhs/stage1.nix
@@ -21,7 +21,6 @@ stdenv.mkDerivation (
 
     makeFlags = [ "PREFIX=${placeholder "out"}" ];
     installTargets = [
-      "targets.conf"
       "oldinstall"
     ];
 
diff --git a/pkgs/development/compilers/microhs/targets.conf b/pkgs/development/compilers/microhs/targets.conf
new file mode 100644
index 000000000000..5d18c29e5e4e
--- /dev/null
+++ b/pkgs/development/compilers/microhs/targets.conf
@@ -0,0 +1,11 @@
+[default]
+cc = "$CC"
+ccflags = "-w -Wall -O3"
+cclibs = ""
+conf = "unix"
+
+[environment]
+cc = "$CC"
+ccflags = "$MHSCCFLAGS"
+cclibs = "$MHSCCLIBS"
+conf = "$MHSCONF"
diff --git a/pkgs/development/haskell-modules/microhs-builder.nix b/pkgs/development/haskell-modules/microhs-builder.nix
index 1a4363d8a372..d7522db0e5e2 100644
--- a/pkgs/development/haskell-modules/microhs-builder.nix
+++ b/pkgs/development/haskell-modules/microhs-builder.nix
@@ -158,9 +158,10 @@ let
   };
 
   hsLibBuildInputs = lib.filter (p: p ? isHaskellLibrary && p.isHaskellLibrary) propagatedBuildInputs;
+  hsLibClosedBuildInputs = lib.closePropagation hsLibBuildInputs;
   compilerWithPkgs = wrapMhs {
     microhs = compiler;
-    packages = hsLibBuildInputs;
+    packages = hsLibClosedBuildInputs;
   };
 
   compilerCommand' = "mhs";
@@ -210,9 +211,16 @@ stdenv.mkDerivation {
 
     echo "Building with ${compilerWithPkgs}"
     mkdir -p "$CABALDIR/${compiler.haskellCompilerName}/packages"
-    ${lib.concatMapStrings (p: ''
-      ln -s ${p}/${compilerLibdir}/packages/${p.name}.pkg $CABALDIR/${compiler.haskellCompilerName}/packages/${p.name}.pkg
-    '') (lib.closePropagation hsLibBuildInputs)}
+    ${lib.concatMapStrings (
+      p:
+      let
+        name = "${p.pname}-${p.version}";
+      in
+      ''
+        printf 'Exposing dependency ${name}\n'
+        ln -s ${p}/${compilerLibdir}/packages/${name}-${p.version}.pkg $CABALDIR/${compiler.haskellCompilerName}/packages/${name}.pkg
+      ''
+    ) hsLibClosedBuildInputs}
 
     runHook postSetupCompilerEnvironment
   '';
