From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrympro: 0.0.9 -> 0.0.10
Date: Mon, 17 Aug 2026 10:24:53 +0000
Message-ID: <553606.patch.1859c896be2c@nixpkgs.nixlore.dev>
In-Reply-To: <553606@nixpkgs.nixlore.dev>
References: <553606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553606/commits/1859c896be2cac4a43546451834824d44d55b192
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/OnFreund/pyrympro/releases/tag/v0.0.10
---
 .../python-modules/pyrympro/default.nix         | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyrympro/default.nix b/pkgs/development/python-modules/pyrympro/default.nix
index 344f1880cd88..57037fb8d249 100644
--- a/pkgs/development/python-modules/pyrympro/default.nix
+++ b/pkgs/development/python-modules/pyrympro/default.nix
@@ -4,21 +4,25 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyrympro";
-  version = "0.0.9";
+  version = "0.0.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OnFreund";
     repo = "pyrympro";
-    tag = "v${version}";
-    hash = "sha256-+KgYdiVuX8Ycw0Odte/EXsoWiMaLmTU6zTeJCw9jwvs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EHYgFAKlkHfrTzhv2VeBeikyoN1wrYejmwxktxuISZw=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [ aiohttp ];
 
@@ -30,7 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to interact with Read Your Meter Pro";
     homepage = "https://github.com/OnFreund/pyrympro";
+    changelog = "https://github.com/OnFreund/pyrympro/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
