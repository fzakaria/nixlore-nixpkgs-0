From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.comfy-kitchen: 0.2.22 -> 0.2.26
Date: Tue, 04 Aug 2026 23:47:39 +0000
Message-ID: <549337.patch.6def545f2c4f@nixpkgs.nixlore.dev>
In-Reply-To: <549337@nixpkgs.nixlore.dev>
References: <549337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549337/commits/6def545f2c4ff99b25e98900c83f832bd5662637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/comfy-kitchen/compare/v0.2.22...v0.2.26
---
 .../python-modules/comfy-kitchen/default.nix          | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/comfy-kitchen/default.nix b/pkgs/development/python-modules/comfy-kitchen/default.nix
index 6b89656a2819..421f1a454cbd 100644
--- a/pkgs/development/python-modules/comfy-kitchen/default.nix
+++ b/pkgs/development/python-modules/comfy-kitchen/default.nix
@@ -6,6 +6,7 @@
   cudaSupport ? config.cudaSupport,
   fetchFromGitHub,
   nanobind,
+  ninja,
   setuptools,
   torch,
   comfyui,
@@ -16,20 +17,16 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "comfy-kitchen";
-  version = "0.2.22";
+  version = "0.2.26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "comfy-kitchen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3neQWBLlB0bFQYbbkIy78eaBBwWQEdpUtDFIt0EIzb0=";
+    hash = "sha256-T/govRMiwiANbVXRizY4W3jz4iN8NuLyM0nVA990Lwg=";
   };
 
-  nativeBuildInputs = lib.optionals cudaSupport [
-    cmake
-  ];
-
   buildInputs = lib.optionals cudaSupport (
     with cudaPackages;
     [
@@ -39,7 +36,9 @@ buildPythonPackage (finalAttrs: {
   );
 
   build-system = [
+    cmake
     nanobind
+    ninja
     setuptools
   ];
 
