From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plotnine: 0.15.0 -> 0.15.1
Date: Mon, 03 Nov 2025 12:22:14 +0000
Message-ID: <458087.patch.24ca495c2120@nixpkgs.nixlore.dev>
In-Reply-To: <458087@nixpkgs.nixlore.dev>
References: <458087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458087/commits/24ca495c212073512824f8311eb23954be70da08
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/has2k1/plotnine/compare/v0.15.0...v0.15.1

Changelog: https://github.com/has2k1/plotnine/releases/tag/v0.15.1
---
 .../development/python-modules/plotnine/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
index d74db8313c2e..18111cc80ac7 100644
--- a/pkgs/development/python-modules/plotnine/default.nix
+++ b/pkgs/development/python-modules/plotnine/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   setuptools-scm,
@@ -24,26 +23,18 @@
 
 buildPythonPackage rec {
   pname = "plotnine";
-  version = "0.15.0";
+  version = "0.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "has2k1";
     repo = "plotnine";
     tag = "v${version}";
-    hash = "sha256-HhsJE5XoQjkIVExsfikTBArh9uq8ob4g2O0byYOsOh8=";
+    hash = "sha256-vYrfA7x/64VHHbcgpvQZ1kyHM0jTS9Cx9a8NzVgs4og=";
   };
 
   build-system = [ setuptools-scm ];
 
-  patches = [
-    (fetchpatch {
-      name = "fix-composition-error-messages.patch";
-      url = "https://github.com/has2k1/plotnine/commit/097192de42d690c227b26ae7638accac0db14589.patch";
-      hash = "sha256-wxfJ36QH0PYdotgqrdE9sKAzKpcIYw7I8uNGhC6J0Gg=";
-    })
-  ];
-
   dependencies = [
     matplotlib
     mizani
