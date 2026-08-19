From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pivy: fix build against swig 4.5
Date: Wed, 19 Aug 2026 18:47:40 +0000
Message-ID: <554403.patch.c5d4d4d345fd@nixpkgs.nixlore.dev>
In-Reply-To: <554403@nixpkgs.nixlore.dev>
References: <554403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554403/commits/c5d4d4d345fd7c646401621b86d6f6b7094081b1
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pivy/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
index 530726004d6d..4c9579b44a67 100644
--- a/pkgs/development/python-modules/pivy/default.nix
+++ b/pkgs/development/python-modules/pivy/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   python,
   pythonRecompileBytecodeHook,
   swig,
@@ -23,6 +24,17 @@ buildPythonPackage rec {
     hash = "sha256-jBc7+hoG1x7KDYPbexPRwnll9qz4qA3Y1w7A7DuES2Y=";
   };
 
+  patches = [
+    # Fix build against SWIG >= 4.5
+    # https://github.com/FreeCAD/pivy/pull/8
+    (fetchpatch {
+      name = "swig-4.5-compat";
+      url = "https://github.com/FreeCAD/pivy/commit/c42d938aec005efda5f0ff114298d7ecb0a494b8.patch";
+      excludes = [ "interfaces/CMakeLists.txt" ];
+      hash = "sha256-Ox+qbmmJA1cBJ7J3LhzFuAwh0q3s2gZPCUKZr/W3cwg=";
+    })
+  ];
+
   nativeBuildInputs = [
     swig
     cmake
