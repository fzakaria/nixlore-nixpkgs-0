From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] aspell: Add withDicts wrapper helper
Date: Sat, 20 Sep 2025 19:53:52 +0000
Message-ID: <444755.patch.e7ac53f0c282@nixpkgs.nixlore.dev>
In-Reply-To: <444755@nixpkgs.nixlore.dev>
References: <444755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444755/commits/e7ac53f0c28214ad964cadcfed60c05419d9ec6f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aspell/aspell-with-dicts.nix | 48 ++++++++++++++------
 pkgs/by-name/as/aspell/package.nix           | 44 +++++++++++++-----
 2 files changed, 65 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/as/aspell/aspell-with-dicts.nix b/pkgs/by-name/as/aspell/aspell-with-dicts.nix
index a66e86bf77f9..7416fcc40312 100644
--- a/pkgs/by-name/as/aspell/aspell-with-dicts.nix
+++ b/pkgs/by-name/as/aspell/aspell-with-dicts.nix
@@ -6,33 +6,51 @@
 # missing. However, invoking aspell directly should be fine.
 
 {
-  aspell,
-  aspellDicts,
-  makeWrapper,
+  lib,
   buildEnv,
+  makeBinaryWrapper,
+  aspell,
+  extraDicts ? [ ],
 }:
 
-f:
+buildEnv {
+  inherit (lib.appendToName "with-dicts" aspell) name version;
 
-let
-  # Dictionaries we want
-  dicts = f aspellDicts;
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  paths = [ aspell ] ++ extraDicts;
+
+  # Lib for the dicts and share for the man pages
+  pathsToLink = [
+    "/lib"
+    "/share"
+  ];
 
-in
-buildEnv {
-  name = "aspell-env";
-  nativeBuildInputs = [ makeWrapper ];
-  paths = [ aspell ] ++ dicts;
   postBuild = ''
-    # Construct wrappers in /bin
-    unlink "$out/bin"
     mkdir -p "$out/bin"
+
     pushd "${aspell}/bin"
     for prg in *; do
       if [ -f "$prg" ]; then
-        makeWrapper "${aspell}/bin/$prg" "$out/bin/$prg" --set ASPELL_CONF "dict-dir $out/lib/aspell"
+        makeWrapper "${aspell}/bin/$prg" "$out/bin/$prg" \
+          --set-default ASPELL_CONF "dict-dir $out/lib/aspell"
       fi
     done
     popd
+
   '';
+  meta = {
+    # So meta.pos still works normally
+    # Unless if just `inherit (aspell) meta;`
+    # was done
+    inherit (aspell.meta)
+      description
+      longDescription
+      homepage
+      changelog
+      license
+      mainProgram
+      maintainers
+      ;
+  };
 }
diff --git a/pkgs/by-name/as/aspell/package.nix b/pkgs/by-name/as/aspell/package.nix
index 579a10f4984a..b88f6417c98f 100644
--- a/pkgs/by-name/as/aspell/package.nix
+++ b/pkgs/by-name/as/aspell/package.nix
@@ -12,6 +12,9 @@
   # for tests
   glibc,
   testers,
+
+  callPackage,
+  aspellDicts,
 }:
 let
   # Source for u-deva.cmap and u-deva.cset: use the Marathi
@@ -72,18 +75,35 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${devaMapsSource}/u-deva.{cmap,cset} $out/lib/aspell/
   '';
 
-  passthru.tests = {
-    uses-curses = testers.runCommand {
-      name = "aspell-curses";
-      buildInputs = [ glibc ];
-      script = ''
-        if ! ldd ${lib.getExe finalAttrs.finalPackage} | grep -q ${ncurses}
-        then
-          echo "Test failure: It does not look like aspell picked up the curses dependency."
-          exit 1
-        fi
-        touch $out
-      '';
+  passthru = {
+    withDicts =
+      f:
+      callPackage ./aspell-with-dicts.nix {
+        aspell = finalAttrs.finalPackage;
+        extraDicts = f aspellDicts;
+      };
+
+    tests = {
+
+      withDicts = testers.testVersion {
+        package = finalAttrs.finalPackage.withDicts (d: [
+          d.zu
+          d.uk
+        ]);
+      };
+
+      uses-curses = testers.runCommand {
+        name = "aspell-curses";
+        buildInputs = [ glibc ];
+        script = ''
+          if ! ldd ${lib.getExe finalAttrs.finalPackage} | grep -q ${ncurses}
+          then
+            echo "Test failure: It does not look like aspell picked up the curses dependency."
+            exit 1
+          fi
+          touch $out
+        '';
+      };
     };
   };
 
