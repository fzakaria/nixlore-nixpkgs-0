From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datalab: add wayland support
Date: Wed, 15 Jul 2026 20:22:05 +0000
Message-ID: <542344.patch.c45e631d7b91@nixpkgs.nixlore.dev>
In-Reply-To: <542344@nixpkgs.nixlore.dev>
References: <542344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542344/commits/c45e631d7b914775649c02407e1977d4e02c9b30
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalab-platform/default.nix | 5 +++++
 pkgs/development/python-modules/sigima/default.nix           | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
index 0c71b8aecb1f..f4012144743d 100644
--- a/pkgs/development/python-modules/datalab-platform/default.nix
+++ b/pkgs/development/python-modules/datalab-platform/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -72,6 +73,9 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs = [
     qt5.qtbase
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    qt5.qtwayland
   ];
 
   build-system = [
@@ -136,6 +140,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "guidata"
+    "numpy"
     "plotpy"
     "scipy"
   ];
diff --git a/pkgs/development/python-modules/sigima/default.nix b/pkgs/development/python-modules/sigima/default.nix
index bf67ac8b0666..4ba1f3fe14f5 100644
--- a/pkgs/development/python-modules/sigima/default.nix
+++ b/pkgs/development/python-modules/sigima/default.nix
@@ -119,6 +119,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "numpy"
     "scipy"
   ];
 
