From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexcel-xls: fix build
Date: Mon, 25 Aug 2025 16:27:02 +0000
Message-ID: <436815.patch.6a2c975c57b0@nixpkgs.nixlore.dev>
In-Reply-To: <436815@nixpkgs.nixlore.dev>
References: <436815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436815/commits/6a2c975c57b06426e58dcfae9cf24ed680d9dff7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removes a patch that is applied in 0.7.1

(cherry picked from commit 88670a3166d12740c3b91d2635a4ffc67eee8eb4)
---
 .../python-modules/pyexcel-xls/default.nix            | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyexcel-xls/default.nix b/pkgs/development/python-modules/pyexcel-xls/default.nix
index 81bcc8ade772..aae42cfeabf7 100644
--- a/pkgs/development/python-modules/pyexcel-xls/default.nix
+++ b/pkgs/development/python-modules/pyexcel-xls/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   pyexcel-io,
   xlrd,
   xlwt,
@@ -24,16 +23,6 @@ buildPythonPackage rec {
     hash = "sha256-wxsx/LfeBxi+NnHxfxk3svzsBcdwOiLQ1660eoHfmLg=";
   };
 
-  patches = [
-    # https://github.com/pyexcel/pyexcel-xls/pull/54
-    (fetchpatch2 {
-      name = "nose-to-pytest.patch";
-      url = "https://github.com/pyexcel/pyexcel-xls/compare/d8953c8ff7dc9a4a3465f2cfc182acafa49f6ea2...9f0d48035114f73077dd0f109395af32b4d9d48b.patch";
-      hash = "sha256-2kVdN+kEYaJjXGzv9eudfKjRweMG0grTd5wnZXIDzUU=";
-      excludes = [ ".github/*" ];
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
