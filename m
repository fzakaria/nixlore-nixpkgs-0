From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] writeTextFile: restructure with stdenvNoCC.mkDerivation
Date: Mon, 04 May 2026 09:23:31 +0000
Message-ID: <516396.patch.fc0e29b4a688@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/fc0e29b4a68867b6f56be8c03ba8d343361d5798
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-builders/default.nix              | 41 +++++++++++--------
 1 file changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 4102719a639b..c1caa4eb1eda 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -112,11 +112,13 @@ rec {
       pos ? builtins.unsafeGetAttrPos "name" args,
     }@args:
 
-    runCommand name
+    stdenvNoCC.mkDerivation
       (
+        finalAttrs:
         {
           inherit
             pos
+            name
             text
             executable
             checkPhase
@@ -132,6 +134,25 @@ rec {
             '';
             destination;
           passAsFile = [ "text" ] ++ derivationArgs.passAsFile or [ ];
+
+          buildCommand =
+            ''
+              target=$out$destination
+              mkdir -p "$(dirname "$target")"
+
+              if [ -e "$textPath" ]; then
+                mv "$textPath" "$target"
+              else
+                echo -n "$text" > "$target"
+              fi
+
+              if [ -n "$executable" ]; then
+                chmod +x "$target"
+              fi
+
+              eval "$checkPhase"
+            '';
+
           meta =
             let
               matches = builtins.match "/bin/([^/]+)" destination;
@@ -149,23 +170,7 @@ rec {
           "meta"
           "passthru"
         ]
-      )
-      ''
-        target=$out$destination
-        mkdir -p "$(dirname "$target")"
-
-        if [ -e "$textPath" ]; then
-          mv "$textPath" "$target"
-        else
-          echo -n "$text" > "$target"
-        fi
-
-        if [ -n "$executable" ]; then
-          chmod +x "$target"
-        fi
-
-        eval "$checkPhase"
-      '';
+      );
 
   # See doc/build-helpers/trivial-build-helpers.chapter.md
   # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-text-writing
