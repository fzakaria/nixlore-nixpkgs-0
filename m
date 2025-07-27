From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.albumentations: use substituteInPlace instead of patch to disable updates
Date: Sun, 27 Jul 2025 14:26:00 +0000
Message-ID: <428847.patch.2272e0e5d7c9@nixpkgs.nixlore.dev>
In-Reply-To: <428847@nixpkgs.nixlore.dev>
References: <428847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428847/commits/2272e0e5d7c90b99e82e11805b9d31ec0b90b2c3
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/albumentations/default.nix        |  7 ++++---
 .../albumentations/dont-check-for-updates.patch      | 12 ------------
 2 files changed, 4 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/development/python-modules/albumentations/dont-check-for-updates.patch

diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
index 114da34aae8c..b5df0a8a36dd 100644
--- a/pkgs/development/python-modules/albumentations/default.nix
+++ b/pkgs/development/python-modules/albumentations/default.nix
@@ -43,9 +43,10 @@ buildPythonPackage rec {
     hash = "sha256-8vUipdkIelRtKwMw63oUBDN/GUI0gegMGQaqDyXAOTQ=";
   };
 
-  patches = [
-    ./dont-check-for-updates.patch
-  ];
+  postPatch = ''
+    substituteInPlace albumentations/__init__.py \
+      --replace-fail 'os.getenv("NO_ALBUMENTATIONS_UPDATE", "")' 'os.getenv("NO_ALBUMENTATIONS_UPDATE", "1")'
+  '';
 
   pythonRelaxDeps = [ "opencv-python" ];
 
diff --git a/pkgs/development/python-modules/albumentations/dont-check-for-updates.patch b/pkgs/development/python-modules/albumentations/dont-check-for-updates.patch
deleted file mode 100644
index 6f9214e02f70..000000000000
--- a/pkgs/development/python-modules/albumentations/dont-check-for-updates.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/albumentations/__init__.py b/albumentations/__init__.py
-index 44ee9b9..ea3bc50 100644
---- a/albumentations/__init__.py
-+++ b/albumentations/__init__.py
-@@ -22,7 +22,3 @@ from .core.transforms_interface import *
- 
- with suppress(ImportError):
-     from .pytorch import *
--
--# Perform the version check after all other initializations
--if os.getenv("NO_ALBUMENTATIONS_UPDATE", "").lower() not in {"true", "1"}:
--    check_for_updates()
