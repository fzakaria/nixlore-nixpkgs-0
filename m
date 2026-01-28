From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.isbnlib: skip failing test on python>=3.14
Date: Wed, 28 Jan 2026 22:36:30 +0000
Message-ID: <484887.patch.387771b7b50c@nixpkgs.nixlore.dev>
In-Reply-To: <484887@nixpkgs.nixlore.dev>
References: <484887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484887/commits/387771b7b50c4567b326ec6cf91fa34ad694c7e7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/isbnlib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/isbnlib/default.nix b/pkgs/development/python-modules/isbnlib/default.nix
index 982e913aa2c6..a6383e0573b1 100644
--- a/pkgs/development/python-modules/isbnlib/default.nix
+++ b/pkgs/development/python-modules/isbnlib/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -16,6 +17,9 @@ buildPythonPackage (finalAttrs: {
   version = "3.10.14";
   pyproject = true;
 
+  # Several tests fail and suggest that the package is incompatible with python >= 3.14
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "xlcnd";
     repo = "isbnlib";
