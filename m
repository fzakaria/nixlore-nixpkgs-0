From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] writeTextFile: reformat after restructuring with stdenvNoCC.mkDerivation
Date: Mon, 04 May 2026 09:23:33 +0000
Message-ID: <516396.patch.2670ee064002@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/2670ee064002906af2cfdc2ef6e16a0c50a6cf64
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              | 106 +++++++++---------
 1 file changed, 52 insertions(+), 54 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 891e3f2109be..5115ed60569c 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -112,65 +112,63 @@ rec {
       pos ? builtins.unsafeGetAttrPos "name" args,
     }@args:
 
-    stdenvNoCC.mkDerivation
-      (
-        finalAttrs:
-        {
-          inherit
-            pos
-            name
-            text
-            executable
-            checkPhase
-            allowSubstitutes
-            preferLocalBuild
-            ;
-          destination =
-            assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination && destination != "/")) ''
-              destination must be an absolute path, relative to the derivation's out path,
-              got '${destination}' instead.
-
-              Ensure that the path starts with a / and specifies at least the filename.
-            '';
-            destination;
-          passAsFile = [ "text" ] ++ derivationArgs.passAsFile or [ ];
+    stdenvNoCC.mkDerivation (
+      finalAttrs:
+      {
+        inherit
+          pos
+          name
+          text
+          executable
+          checkPhase
+          allowSubstitutes
+          preferLocalBuild
+          ;
+        destination =
+          assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination && destination != "/")) ''
+            destination must be an absolute path, relative to the derivation's out path,
+            got '${destination}' instead.
 
-          buildCommand =
-            ''
-              target=$out$destination
-              mkdir -p "$(dirname "$target")"
+            Ensure that the path starts with a / and specifies at least the filename.
+          '';
+          destination;
+        passAsFile = [ "text" ] ++ derivationArgs.passAsFile or [ ];
+
+        buildCommand = ''
+          target=$out$destination
+          mkdir -p "$(dirname "$target")"
 
-              if [ -e "$textPath" ]; then
-                mv "$textPath" "$target"
-              else
-                echo -n "$text" > "$target"
-              fi
+          if [ -e "$textPath" ]; then
+            mv "$textPath" "$target"
+          else
+            echo -n "$text" > "$target"
+          fi
 
-              if [ -n "$executable" ]; then
-                chmod +x "$target"
-              fi
+          if [ -n "$executable" ]; then
+            chmod +x "$target"
+          fi
 
-              eval "$checkPhase"
-            '';
+          eval "$checkPhase"
+        '';
 
-          meta =
-            let
-              matches = builtins.match "/bin/([^/]+)" finalAttrs.destination;
-              isProgram = finalAttrs.executable && matches != null;
-            in
-            {
-              ${if isProgram then "mainProgram" else null} = lib.head matches;
-            }
-            // meta
-            // derivationArgs.meta or { };
-          passthru = passthru // derivationArgs.passthru or { };
-        }
-        // removeAttrs derivationArgs [
-          "passAsFile"
-          "meta"
-          "passthru"
-        ]
-      );
+        meta =
+          let
+            matches = builtins.match "/bin/([^/]+)" finalAttrs.destination;
+            isProgram = finalAttrs.executable && matches != null;
+          in
+          {
+            ${if isProgram then "mainProgram" else null} = lib.head matches;
+          }
+          // meta
+          // derivationArgs.meta or { };
+        passthru = passthru // derivationArgs.passthru or { };
+      }
+      // removeAttrs derivationArgs [
+        "passAsFile"
+        "meta"
+        "passthru"
+      ]
+    );
 
   # See doc/build-helpers/trivial-build-helpers.chapter.md
   # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-text-writing
