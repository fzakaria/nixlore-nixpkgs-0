From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] some dash
Date: Mon, 29 Dec 2025 03:34:20 +0000
Message-ID: <474951.patch.bc39c5566b42@nixpkgs.nixlore.dev>
In-Reply-To: <474951@nixpkgs.nixlore.dev>
References: <474951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474951/commits/bc39c5566b42180bbb307c7e04ad91a3317f39d6
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dash/package.nix             | 13 ++++++++++---
 pkgs/stdenv/linux/default.nix                | 16 ++++++++--------
 pkgs/stdenv/linux/stdenv-bootstrap-tools.nix |  6 +++---
 pkgs/top-level/all-packages.nix              |  6 +++++-
 4 files changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/da/dash/package.nix b/pkgs/by-name/da/dash/package.nix
index 030968dbc904..01a8b8755452 100644
--- a/pkgs/by-name/da/dash/package.nix
+++ b/pkgs/by-name/da/dash/package.nix
@@ -7,6 +7,7 @@
   libedit,
   runCommand,
   dash,
+  isInteractive ? true,
 
   # Reverse dependency smoke tests
   tests,
@@ -27,17 +28,23 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isStatic [ pkg-config ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  buildInputs = [ libedit ];
+  buildInputs = lib.optionals isInteractive [ libedit ];
 
   hardeningDisable = [ "strictflexarrays3" ];
 
-  configureFlags = [ "--with-libedit" ];
-  preConfigure = lib.optional stdenv.hostPlatform.isStatic ''
+  configureFlags = lib.optionals isInteractive [ "--with-libedit" ];
+  preConfigure = lib.optionals (isInteractive && stdenv.hostPlatform.isStatic) ''
     export LIBS="$(''${PKG_CONFIG:-pkg-config} --libs --static libedit)"
   '';
 
+  doCheck = false; # for now
+
   enableParallelBuilding = true;
 
+  postInstall = ''
+    ln -s dash "$out/bin/sh"
+  '';
+
   passthru = {
     shellPath = "/bin/dash";
     tests = {
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 6881718eb362..767f70c2da06 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -33,7 +33,7 @@
 # To explore build-time dependencies in graphical form one can use
 # the following:
 #     $ nix-store --query --graph $(nix-instantiate -A stdenv) |
-#         grep -P -v '[.]sh|[.]patch|bash|[.]tar' | # avoid clutter
+#         grep -P -v '[.]sh|[.]patch|dash|[.]tar' | # avoid clutter
 #         dot -Tsvg > stdenv-final.svg
 #
 # To find all the packages built by a particular stdenv instance:
@@ -46,7 +46,7 @@
 #
 # To verify which stdenv was used to build a given final package:
 #     $ nix-store --query --graph $(nix-instantiate -A stdenv) |
-#       grep -P -v '[.]sh|[.]patch|bash|[.]tar' |
+#       grep -P -v '[.]sh|[.]patch|dash|[.]tar' |
 #       grep -P '.*stdenv.*->.*glibc-2'
 #     "...-bootstrap-stage2-stdenv-linux.drv" -> "...-glibc-2.35-224.drv";
 #
@@ -402,7 +402,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         ${localSystem.libc} = prevStage.${localSystem.libc};
         gmp = super.gmp.override { cxx = false; };
         # This stage also rebuilds binutils which will of course be used only in the next stage.
-        # We inherit this until stage3, in stage4 it will be rebuilt using the adjacent bash/runtimeShell pkg.
+        # We inherit this until stage3, in stage4 it will be rebuilt using the adjacent dash/runtimeShell pkg.
         # TODO(@sternenseemann): Can we already build the wrapper with the actual runtimeShell here?
         # Historically, the wrapper didn't use runtimeShell, so the used shell had to be changed explicitly
         # (or stdenvNoCC.shell would be used) which happened in stage4.
@@ -471,7 +471,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               ];
 
               # This is a separate phase because gcc assembles its phase scripts
-              # in bash instead of nix (we should fix that).
+              # in dash instead of nix (we should fix that).
               preFixupPhases = (a.preFixupPhases or [ ]) ++ [ "preFixupXgccPhase" ];
 
               # This is needed to prevent "error: cycle detected in build of '...-xgcc-....drv'
@@ -782,7 +782,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
         extraAttrs = {
           inherit bootstrapTools;
-          shellPackage = prevStage.bash;
+          shellPackage = prevStage.dash;
         };
 
         disallowedRequisites = [ bootstrapTools.out ];
@@ -795,7 +795,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               bzip2
               xz
               zlib
-              bashNonInteractive
+              dashNonInteractive
               binutils
               coreutils
               diffutils
@@ -831,7 +831,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               gzip
               bzip2
               xz
-              bashNonInteractive
+              dashNonInteractive
               binutils.bintools
               coreutils
               diffutils
@@ -891,7 +891,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               gzip
               bzip2
               xz
-              bashNonInteractive
+              dashNonInteractive
               coreutils
               diffutils
               findutils
diff --git a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
index e4f1ae734205..d5dfe1036208 100644
--- a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  bashNonInteractive,
+  dashNonInteractive,
   binutils,
   bootBinutils,
   bootGCC,
@@ -106,11 +106,11 @@ stdenv.mkDerivation (finalAttrs: {
       throw "unsupported libc for bootstrap tools"
   )
   + ''
-    # Copy coreutils, bash, etc.
+    # Copy coreutils, dash, etc.
     cp -d ${coreutilsMinimal.out}/bin/* $out/bin
     (cd $out/bin && rm vdir dir sha*sum pinky factor pathchk runcon shuf who whoami shred users)
 
-    cp ${bashNonInteractive.out}/bin/bash $out/bin
+    cp ${dashNonInteractive.out}/bin/dash $out/bin
     cp ${findutils.out}/bin/find $out/bin
     cp ${findutils.out}/bin/xargs $out/bin
     cp -d ${diffutils.out}/bin/* $out/bin
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a81eb492ecac..8c4fb2e22cb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4114,7 +4114,11 @@ with pkgs;
   ### SHELLS
 
   runtimeShell = "${runtimeShellPackage}${runtimeShellPackage.shellPath}";
-  runtimeShellPackage = bashNonInteractive;
+  runtimeShellPackage = dashNonInteractive;
+
+  dashNonInteractive = callPackage ../by-name/da/dash/package.nix {
+    isInteractive = false;
+  };
 
   bash = callPackage ../shells/bash/5.nix { };
   bashNonInteractive = lowPrio (
