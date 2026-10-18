From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.bsuite: switch to fetchFromGitHub
Date: Sun, 18 Oct 2026 12:54:00 +0000
Message-ID: <575599.patch.fa80c1a43f68@nixpkgs.nixlore.dev>
In-Reply-To: <575599@nixpkgs.nixlore.dev>
References: <575599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575599/commits/fa80c1a43f68f610be2201f48239531380a36735
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bsuite/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bsuite/default.nix b/pkgs/development/python-modules/bsuite/default.nix
index c35a5a7b4203..f581ab633da4 100644
--- a/pkgs/development/python-modules/bsuite/default.nix
+++ b/pkgs/development/python-modules/bsuite/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -25,7 +26,6 @@
   distrax,
   dm-haiku,
   dm-sonnet,
-  fetchPypi,
   optax,
   pytestCheckHook,
   rlax,
@@ -37,9 +37,11 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.6";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-GPHmxJ/0CSKItlfk+YPHeUaTMA+4U81l1Z4Cfe+hikA=";
+  src = fetchFromGitHub {
+    owner = "google-deepmind";
+    repo = "bsuite";
+    tag = finalAttrs.version;
+    hash = "sha256-5TeNyPY0taVLhhQVXwYGMPXBeDzY+6jOt6LXBrHxE9M=";
   };
 
   build-system = [ setuptools ];
