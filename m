From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pbr: use setuptools_80
Date: Sat, 08 Aug 2026 19:08:02 +0000
Message-ID: <550563.patch.85b61eeb7ed6@nixpkgs.nixlore.dev>
In-Reply-To: <550563@nixpkgs.nixlore.dev>
References: <550563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550563/commits/85b61eeb7ed61f4672a580cccf34f8e1bda0f781
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For jenkins-job-builder.

(cherry picked from commit c32b01ce6dacf9d1f24e2d96f6fc7081bf16d03d)
---
 pkgs/development/python-modules/pbr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
index d0ea8d49103c..48b2fad0aa8e 100644
--- a/pkgs/development/python-modules/pbr/default.nix
+++ b/pkgs/development/python-modules/pbr/default.nix
@@ -4,7 +4,7 @@
   callPackage,
   distutils,
   fetchPypi,
-  setuptools,
+  setuptools_80,
 }:
 
 buildPythonPackage rec {
@@ -17,11 +17,11 @@ buildPythonPackage rec {
     hash = "sha256-tGAE7DClMkZyaD7ISK7Z6PxQCw0mHUCjIpwtK7/O3Ck=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools_80 ];
 
   dependencies = [
     distutils # for distutils.command in pbr/packaging.py
-    setuptools # for pkg_resources
+    setuptools_80 # for pkg_resources
   ];
 
   # check in passthru.tests.pytest to escape infinite recursion with fixtures
