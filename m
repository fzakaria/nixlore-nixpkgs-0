From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/48] python3Packages.importlib-metadata: enable structuredAttrs, use finalAttrs
Date: Mon, 27 Jul 2026 10:42:31 +0000
Message-ID: <546248.patch.0dcc15a6e313@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/0dcc15a6e31370cd14a13690292cd840d1e50411
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/importlib-metadata/default.nix         | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
index 41e0fdb0ca17..f637e6e86e89 100644
--- a/pkgs/development/python-modules/importlib-metadata/default.nix
+++ b/pkgs/development/python-modules/importlib-metadata/default.nix
@@ -11,14 +11,14 @@
   sage,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "importlib-metadata";
   version = "9.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "importlib_metadata";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-pPV6tZnmouMBbXWVz9cutGYaUQbnh6lbzJDHEFuDHvw=";
   };
 
@@ -45,6 +45,8 @@ buildPythonPackage rec {
     inherit sage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Read metadata from Python packages";
     homepage = "https://importlib-metadata.readthedocs.io/";
@@ -53,4 +55,4 @@ buildPythonPackage rec {
       fab
     ];
   };
-}
+})
