From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chex: 0.1.90 -> 0.1.91
Date: Mon, 01 Sep 2025 23:27:42 +0000
Message-ID: <439372.patch.c8df60c61e98@nixpkgs.nixlore.dev>
In-Reply-To: <439372@nixpkgs.nixlore.dev>
References: <439372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439372/commits/c8df60c61e9824e3f69346fcd5e92af194093374
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deepmind/chex/compare/v0.1.90...v0.1.91

Changelog: https://github.com/google-deepmind/chex/releases/tag/v0.1.91
---
 pkgs/development/python-modules/chex/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
index 8ec1a28dd608..b023b751a4cd 100644
--- a/pkgs/development/python-modules/chex/default.nix
+++ b/pkgs/development/python-modules/chex/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
+  flit-core,
 
   # dependencies
   absl-py,
@@ -22,18 +22,23 @@
 
 buildPythonPackage rec {
   pname = "chex";
-  version = "0.1.90";
+  version = "0.1.91";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = "chex";
     tag = "v${version}";
-    hash = "sha256-nZYfkK73p3HpUOMPyqkV4YR3BDGrpdZrl36dmfZt7Bk=";
+    hash = "sha256-lJ9+kvG7dRtfDVgvkcJ9/jtnX0lMfxY4mmZ290y/74U=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    flit-core
+  ];
 
+  pythonRelaxDeps = [
+    "typing_extensions"
+  ];
   dependencies = [
     absl-py
     jax
