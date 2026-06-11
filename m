From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn-3: 3.0.0-unstable-2026-06-02 -> 3.0.0-unstable-2026-06-10
Date: Thu, 11 Jun 2026 18:23:23 +0000
Message-ID: <530814.patch.1eb8b2303025@nixpkgs.nixlore.dev>
In-Reply-To: <530814@nixpkgs.nixlore.dev>
References: <530814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530814/commits/1eb8b23030254f6f358b3ab66e9c5e101878ca95
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flash-attn-3/default.nix     | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn-3/default.nix b/pkgs/development/python-modules/flash-attn-3/default.nix
index 80afc2c37e68..19b6b11082b3 100644
--- a/pkgs/development/python-modules/flash-attn-3/default.nix
+++ b/pkgs/development/python-modules/flash-attn-3/default.nix
@@ -11,8 +11,8 @@
   # dependencies
   einops,
 
-  # tests
-  pytestCheckHook,
+  # passthru
+  nix-update-script,
 }:
 
 let
@@ -20,7 +20,7 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flash-attn-3";
-  version = "3.0.0-unstable-2026-06-02";
+  version = "3.0.0-unstable-2026-06-10";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -33,8 +33,8 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Dao-AILab";
     repo = "flash-attention";
-    rev = "b02b07e1a10238fe12831b80a8937ed59b1353a5";
-    hash = "sha256-LALX4lYioJLYssoQ0rJCC5M2Ij28wtP7ucpGkKIzmmg=";
+    rev = "fc8cbad6b6b90220cf6ef8121c29e299a3ba7d9a";
+    hash = "sha256-6HxeLAahkWO5pghszfLS6i8Ju67sAxjWnDk0RYRuY88=";
     fetchSubmodules = true;
   };
 
@@ -96,6 +96,13 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   # Tests require access to a physical GPU
   doCheck = false;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=v(3.*)"
+    ];
+  };
+
   meta = {
     description = "Official implementation of FlashAttention-3";
     homepage = "https://github.com/Dao-AILab/flash-attention/blob/main/hopper";
