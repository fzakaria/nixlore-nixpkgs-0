From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.raygeo: 1.68.0 -> 1.73.0
Date: Thu, 12 Nov 2026 17:41:32 +0000
Message-ID: <587278.patch.d2ab855e5941@nixpkgs.nixlore.dev>
In-Reply-To: <587278@nixpkgs.nixlore.dev>
References: <587278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587278/commits/d2ab855e59416e63c23823f1850bbcb951fa36f0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/raygeo/default.nix         | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/raygeo/default.nix b/pkgs/development/python-modules/raygeo/default.nix
index bc01a30076bc..4d468f93dfc3 100644
--- a/pkgs/development/python-modules/raygeo/default.nix
+++ b/pkgs/development/python-modules/raygeo/default.nix
@@ -2,11 +2,18 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  cargo,
-  rustc,
+
+  # build
+  pkg-config,
+  pyprojectVersionPatchHook,
   rustPlatform,
+  zstd,
+
+  # dependencies
   msgpack,
   numpy,
+
+  # test
   dejavu_fonts,
   makeFontsConf,
   pycairo,
@@ -15,28 +22,30 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "raygeo";
-  version = "1.68.0";
+  version = "1.76.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "barebaric";
     repo = "raygeo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MBy5lKXwAK+gobegNEKUdBLuh1br6z778wLMcYCqk0g=";
+    hash = "sha256-eTUM9mgt02i3e2g9kIaHCtPtetkSBGtBeMniwP/GH5U=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-3LkEttV4JYGxtEmIZCtihE6LZRP0F0naitb19OARtB8=";
+    hash = "sha256-0TyUurWGFKHgLvrLJBRFZC/0vWaLf+SxE+lnHMMT3WI=";
   };
 
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
-    cargo
-    rustc
+    pyprojectVersionPatchHook
+    pkg-config
   ];
 
+  buildInputs = [ zstd ];
+
   dependencies = [
     msgpack
     numpy
