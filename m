From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packges.scikit-base: migrate to finalAttrs
Date: Thu, 27 Aug 2026 22:32:44 +0000
Message-ID: <557188.patch.25a4331af51f@nixpkgs.nixlore.dev>
In-Reply-To: <557188@nixpkgs.nixlore.dev>
References: <557188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557188/commits/25a4331af51f0786f7eae62209d25fb140fa24c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 pkgs/development/python-modules/scikit-base/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-base/default.nix b/pkgs/development/python-modules/scikit-base/default.nix
index 50cebbfd1867..29eafb0e1b91 100644
--- a/pkgs/development/python-modules/scikit-base/default.nix
+++ b/pkgs/development/python-modules/scikit-base/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "scikit-base";
   version = "1.1.1";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sktime";
     repo = "skbase";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-taDnQFqLZbLbP3lEREqINUj026Y8Hi/hQkV9qslqKe4=";
   };
 
@@ -27,7 +27,8 @@ buildPythonPackage rec {
   meta = {
     description = "Base classes for creating scikit-learn-like parametric objects, and tools for working with them";
     homepage = "https://github.com/sktime/skbase";
+    changelog = "https://github.com/sktime/skbase/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ kirillrdy ];
   };
-}
+})
