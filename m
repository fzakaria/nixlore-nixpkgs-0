From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dbfread: modernize
Date: Mon, 07 Sep 2026 11:30:32 +0000
Message-ID: <560849.patch.3d9c5eac379c@nixpkgs.nixlore.dev>
In-Reply-To: <560849@nixpkgs.nixlore.dev>
References: <560849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560849/commits/3d9c5eac379c633df35de66cd34793f127d47f06
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbfread/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dbfread/default.nix b/pkgs/development/python-modules/dbfread/default.nix
index fdc08dedc046..2585a330dc32 100644
--- a/pkgs/development/python-modules/dbfread/default.nix
+++ b/pkgs/development/python-modules/dbfread/default.nix
@@ -5,22 +5,26 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dbfread";
   version = "2.0.7";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "07c8a9af06ffad3f6f03e8fe91ad7d2733e31a26d2b72c4dd4cfbae07ee3b73d";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-B8iprwb/rT9vA+j+ka19JzPjGibStyxN1M+64H7jtz0=";
   };
 
   build-system = [ setuptools ];
 
+  pythonImportsCheck = [ "dbfread" ];
+
   meta = {
     description = "Read DBF Files with Python";
     homepage = "https://dbfread.readthedocs.org/";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
