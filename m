From: "Sam Cribbs" <samuel_cribbs@berkeley.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] godot: set __structuredAttrs and strictDeps to true
Date: Fri, 19 Jun 2026 00:19:05 +0000
Message-ID: <533148.patch.8bcc5d47273d@nixpkgs.nixlore.dev>
In-Reply-To: <533148@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148/commits/8bcc5d47273de804357f02b12517a986cc0eee34
X-GitHub-Login: zabenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GitHub Copilot
---
 pkgs/development/tools/godot/common.nix               | 4 +++-
 pkgs/development/tools/godot/export-templates-bin.nix | 4 ++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index a7b38916f72b..35d560d10204 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -341,6 +341,8 @@ let
         );
 
       attrs = finalAttrs: {
+        __structuredAttrs = true;
+
         pname = "godot${suffix}";
         inherit version;
 
@@ -645,7 +647,7 @@ let
           # when building the mono editor, we need to build the assemblies
           # before generating the bundle
           + lib.optionalString stdenv.hostPlatform.isDarwin ''
-            scons $sconsFlags generate_bundle=yes
+            scons "''${sconsFlags[@]}" generate_bundle=yes
           ''
         );
 
diff --git a/pkgs/development/tools/godot/export-templates-bin.nix b/pkgs/development/tools/godot/export-templates-bin.nix
index d6fe6890c281..642af51dc9e8 100644
--- a/pkgs/development/tools/godot/export-templates-bin.nix
+++ b/pkgs/development/tools/godot/export-templates-bin.nix
@@ -14,6 +14,8 @@
 # https://docs.godotengine.org/en/stable/tutorials/export/exporting_projects.html#export-templates
 let
   self = stdenvNoCC.mkDerivation {
+    __structuredAttrs = true;
+
     pname = "godot-export-templates${lib.optionalString withMono "-mono"}-bin";
     version = version;
 
@@ -26,6 +28,8 @@ let
       unzip
     ];
 
+    strictDeps = true;
+
     unpackPhase = ''
       runHook preUnpack
       unzip -q "$src"
