From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.griffecli: inherit version and src from griffelib
Date: Tue, 18 Aug 2026 14:21:57 +0000
Message-ID: <553942.patch.881390f49723@nixpkgs.nixlore.dev>
In-Reply-To: <553942@nixpkgs.nixlore.dev>
References: <553942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553942/commits/881390f49723921b4ac6ac1de19dd0982a3d4068
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/griffecli/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/griffecli/default.nix b/pkgs/development/python-modules/griffecli/default.nix
index 56f5913fc4f1..6231806108e6 100644
--- a/pkgs/development/python-modules/griffecli/default.nix
+++ b/pkgs/development/python-modules/griffecli/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   colorama,
-  fetchFromGitHub,
+  griffe,
   griffelib,
   hatchling,
   pdm-backend,
@@ -11,15 +11,9 @@
 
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
+  inherit (griffe) version src;
 
   sourceRoot = "${finalAttrs.src.name}/packages/griffecli";
 
