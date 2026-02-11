From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot-mono: fix darwin build
Date: Wed, 11 Feb 2026 18:14:24 +0000
Message-ID: <489489.patch.1aac50609096@nixpkgs.nixlore.dev>
In-Reply-To: <489489@nixpkgs.nixlore.dev>
References: <489489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489489/commits/1aac5060909654738c2b014d13f2ef3b2489260b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 4c712a6feab1..48eeca61fa6a 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -447,7 +447,8 @@ let
           // lib.optionalAttrs (lib.versionAtLeast version "4.5") {
             redirect_build_objects = false; # Avoid copying build objects to output
           }
-          // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+          # see postBuild
+          // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && !(editor && withMono)) {
             generate_bundle = "yes";
           }
         );
@@ -640,12 +641,19 @@ let
           ]
         );
 
-        postBuild = lib.optionalString (editor && withMono) ''
-          echo "Generating Glue"
-          bin/${binary} --headless --generate-mono-glue modules/mono/glue
-          echo "Building C#/.NET Assemblies"
-          python modules/mono/build_scripts/build_assemblies.py --godot-output-dir bin --precision=${withPrecision}
-        '';
+        postBuild = lib.optionalString (editor && withMono) (
+          ''
+            echo "Generating Glue"
+            bin/${binary} --headless --generate-mono-glue modules/mono/glue
+            echo "Building C#/.NET Assemblies"
+            python modules/mono/build_scripts/build_assemblies.py --godot-output-dir bin --precision=${withPrecision}
+          ''
+          # when building the mono editor, we need to build the assemblies
+          # before generating the bundle
+          + lib.optionalString stdenv.hostPlatform.isDarwin ''
+            scons $sconsFlags generate_bundle=yes
+          ''
+        );
 
         installPhase = ''
           runHook preInstall
@@ -686,7 +694,7 @@ let
             ''
             + lib.optionalString stdenv.hostPlatform.isDarwin ''
               mkdir -p "$out"/Applications
-              cp -r bin/godot_macos_editor.app "$out"/Applications/Godot.app
+              cp -r bin/godot_macos_editor${lib.optionalString withMono "_mono"}.app "$out"/Applications/GodotMono.app
             ''
           else
             let
