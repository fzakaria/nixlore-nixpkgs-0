From: "Sam Cribbs" <samuel_cribbs@berkeley.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] godot: set __structuredAttrs and strictDeps to true
Date: Wed, 24 Jun 2026 15:49:18 +0000
Message-ID: <534983.patch.1ae521d958f1@nixpkgs.nixlore.dev>
In-Reply-To: <534983@nixpkgs.nixlore.dev>
References: <534983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534983/commits/1ae521d958f100c3ffe557b6392a84c2e15389e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GitHub Copilot
(cherry picked from commit 8bcc5d47273de804357f02b12517a986cc0eee34)
---
 pkgs/development/tools/godot/common.nix               | 4 +++-
 pkgs/development/tools/godot/export-templates-bin.nix | 4 ++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index f2d068f68adc..424aef66a0c9 100644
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
