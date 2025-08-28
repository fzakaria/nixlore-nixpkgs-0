From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python313Packages.primer3: add distutils
Date: Thu, 28 Aug 2025 10:31:14 +0000
Message-ID: <437875.patch.7ba818c0052a@nixpkgs.nixlore.dev>
In-Reply-To: <437875@nixpkgs.nixlore.dev>
References: <437875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437875/commits/7ba818c0052a390e0d97e45c2774ccb0660907a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primer3/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/primer3/default.nix b/pkgs/development/python-modules/primer3/default.nix
index 2c93e066ad14..7e15a122711a 100644
--- a/pkgs/development/python-modules/primer3/default.nix
+++ b/pkgs/development/python-modules/primer3/default.nix
@@ -2,10 +2,11 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchFromGitHub,
+  click,
   cython,
+  distutils,
+  fetchFromGitHub,
   gcc,
-  click,
   pytestCheckHook,
   pythonOlder,
   setuptools,
@@ -25,7 +26,10 @@ buildPythonPackage rec {
     hash = "sha256-GrVYYjS/+LZScZETfk7YcSy2yrWc3SPumXvyQeEpFUg=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    distutils
+    setuptools
+  ];
 
   nativeBuildInputs = [ cython ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ gcc ];
 
