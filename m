From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.quil: 0.16.0 -> 0.17.0
Date: Wed, 10 Sep 2025 00:34:04 +0000
Message-ID: <441627.patch.cb43406f18ac@nixpkgs.nixlore.dev>
In-Reply-To: <441627@nixpkgs.nixlore.dev>
References: <441627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441627/commits/cb43406f18acaaa150fc26666334faf323938359
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rigetti/quil-rs/compare/quil-py/v0.16.0...quil-py/v0.17.0

Changelog: https://github.com/rigetti/quil-rs/blob/quil-py/v0.17.0/quil-py/CHANGELOG.md
---
 pkgs/development/python-modules/quil/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/quil/default.nix b/pkgs/development/python-modules/quil/default.nix
index b674d3b178ad..24e428d33607 100644
--- a/pkgs/development/python-modules/quil/default.nix
+++ b/pkgs/development/python-modules/quil/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "quil";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   # error: the configured Python interpreter version (3.13) is newer than PyO3's maximum supported version (3.12)
@@ -21,12 +21,12 @@ buildPythonPackage rec {
     owner = "rigetti";
     repo = "quil-rs";
     tag = "quil-py/v${version}";
-    hash = "sha256-sj+JjE6y+toIjHO1J2g+3gzQMcfSa6zzQeOySATU48w=";
+    hash = "sha256-sQvHar52IFVUM+AssPEtBcSGVEma9e909K/5c8H0WQw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-0KZikbCJgg4prR9XxfCJcZOTiV2Hcob2zLurxqCkH6I=";
+    hash = "sha256-3qFrsevaVP2tPf0OV0hW6HhhWsj2BM/2sZUvdq1Aa4k=";
   };
 
   buildAndTestSubdir = "quil-py";
@@ -50,6 +50,10 @@ buildPythonPackage rec {
     syrupy
   ];
 
+  pytestFlags = [
+    "quil-py/tests_py"
+  ];
+
   meta = {
     changelog = "https://github.com/rigetti/quil-rs/blob/${src.tag}/quil-py/CHANGELOG.md";
     description = "Python package for building and parsing Quil programs";
