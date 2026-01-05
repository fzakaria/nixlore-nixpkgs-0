From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.cmudict: migrate to finalAttrs
Date: Mon, 05 Jan 2026 05:39:08 +0000
Message-ID: <477045.patch.7a33cc6a6723@nixpkgs.nixlore.dev>
In-Reply-To: <477045@nixpkgs.nixlore.dev>
References: <477045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477045/commits/7a33cc6a6723f0a94970f9674bbee827b047a228
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmudict/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cmudict/default.nix b/pkgs/development/python-modules/cmudict/default.nix
index 601b51676d2a..c43bb3089540 100644
--- a/pkgs/development/python-modules/cmudict/default.nix
+++ b/pkgs/development/python-modules/cmudict/default.nix
@@ -7,7 +7,7 @@
   importlib-resources,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cmudict";
   version = "1.1.3";
   pyproject = true;
@@ -27,10 +27,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "cmudict" ];
 
   meta = {
-    changelog = "https://github.com/prosegrinder/python-cmudict/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/prosegrinder/python-cmudict/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "A versioned python wrapper package for The CMU Pronouncing Dictionary data files";
     homepage = "https://pypi.org/project/cmudict/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ sandarukasa ];
   };
-}
+})
