From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.griffecli: inherit version and src from griffelib
Date: Thu, 20 Aug 2026 17:47:19 +0000
Message-ID: <554764.patch.95ea17c3a4ba@nixpkgs.nixlore.dev>
In-Reply-To: <554764@nixpkgs.nixlore.dev>
References: <554764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554764/commits/95ea17c3a4ba97953bd0d2f22b842282ed6e4cf3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/griffecli/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/griffecli/default.nix b/pkgs/development/python-modules/griffecli/default.nix
index 56f5913fc4f1..625151433ddc 100644
--- a/pkgs/development/python-modules/griffecli/default.nix
+++ b/pkgs/development/python-modules/griffecli/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   colorama,
-  fetchFromGitHub,
   griffelib,
   hatchling,
   pdm-backend,
@@ -11,15 +10,9 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "griffecli";
-  version = "2.2.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "mkdocstrings";
-    repo = "griffe";
-    tag = finalAttrs.version;
-    hash = "sha256-RiQRc83o0gZ2jjBjUvmwFQY1Q/kAyF4u2ajBPXrkhzM=";
-  };
+  inherit (griffelib) version src;
 
   sourceRoot = "${finalAttrs.src.name}/packages/griffecli";
 
