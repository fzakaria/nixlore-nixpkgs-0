From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.alpha-vantage: migrate to finalAttrs
Date: Sun, 02 Aug 2026 21:13:23 +0000
Message-ID: <548568.patch.929049065e0f@nixpkgs.nixlore.dev>
In-Reply-To: <548568@nixpkgs.nixlore.dev>
References: <548568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548568/commits/929049065e0f783b6da06c71a09f5e5a0740b760
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alpha-vantage/default.nix         | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/alpha-vantage/default.nix b/pkgs/development/python-modules/alpha-vantage/default.nix
index 11de33f1c985..ecbb55c737aa 100644
--- a/pkgs/development/python-modules/alpha-vantage/default.nix
+++ b/pkgs/development/python-modules/alpha-vantage/default.nix
@@ -11,7 +11,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "alpha-vantage";
   version = "3.0.0";
   pyproject = true;
@@ -19,13 +19,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "RomelTorres";
     repo = "alpha_vantage";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Ae9WqEsAjJcD62NZOPh6a49g1wY4KMswzixDAZEtWkw=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail "version='2.3.1'," "version='${version}',"
+      --replace-fail "version='2.3.1'," "version='${finalAttrs.version}',"
 
     # Files are only linked
     rm alpha_vantage/async_support/*
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     requests-mock
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   # Starting with 3.0.0 most tests require an API key
   doCheck = false;
@@ -60,8 +60,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module for the Alpha Vantage API";
     homepage = "https://github.com/RomelTorres/alpha_vantage";
-    changelog = "https://github.com/RomelTorres/alpha_vantage/releases/tag/${version}";
+    changelog = "https://github.com/RomelTorres/alpha_vantage/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
