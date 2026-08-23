From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.quil: 0.35.0 -> 0.37.2
Date: Sun, 23 Aug 2026 07:51:21 +0000
Message-ID: <555661.patch.d05123ab8f3d@nixpkgs.nixlore.dev>
In-Reply-To: <555661@nixpkgs.nixlore.dev>
References: <555661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555661/commits/d05123ab8f3d1712bc214fe05b005500ab6937e1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rigetti/quil-rs/blob/quil-rs/v0.37.2/quil-rs/CHANGELOG.md
---
 pkgs/development/python-modules/quil/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/quil/default.nix b/pkgs/development/python-modules/quil/default.nix
index 575b62ec9621..ed5384a9fb78 100644
--- a/pkgs/development/python-modules/quil/default.nix
+++ b/pkgs/development/python-modules/quil/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hypothesis,
   rustPlatform,
   numpy,
   pytestCheckHook,
@@ -10,19 +11,19 @@
 
 buildPythonPackage rec {
   pname = "quil";
-  version = "0.35.0";
+  version = "0.37.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "quil-rs";
     tag = "quil-rs/v${version}";
-    hash = "sha256-QWW8+cup81eyedDTU3jgslNanaj0+D2jI5XQMS3ZUIo=";
+    hash = "sha256-P9CSHbmzPWrr6DYt7mlqxyXuHb1p1CaGArX+pLYm4Ak=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-cIWnTuxoFqkl+0W6NH9DwNokq7RKdNggFLwPYgkbHho=";
+    hash = "sha256-Cu2wyBF1bjwQkn22JJlMPBSuEn09f5zxebVp8CWI13o=";
   };
 
   buildAndTestSubdir = "quil-rs";
@@ -42,6 +43,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    hypothesis
     pytestCheckHook
     syrupy
   ];
