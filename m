From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.unicodecsv: modernize and migrate to pyproject
Date: Fri, 22 May 2026 00:54:43 +0000
Message-ID: <522859.patch.ff53b20c9ea1@nixpkgs.nixlore.dev>
In-Reply-To: <522859@nixpkgs.nixlore.dev>
References: <522859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522859/commits/ff53b20c9ea15d507c978982a96c15f1264127b2
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unicodecsv/default.nix           | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/unicodecsv/default.nix b/pkgs/development/python-modules/unicodecsv/default.nix
index d17af2994b96..c23c89ae5dd4 100644
--- a/pkgs/development/python-modules/unicodecsv/default.nix
+++ b/pkgs/development/python-modules/unicodecsv/default.nix
@@ -2,19 +2,22 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   version = "0.14.1";
-  format = "setuptools";
   pname = "unicodecsv";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     sha256 = "1z7pdwkr6lpsa7xbyvaly7pq3akflbnz8gq62829lr28gl1hi301";
   };
 
-  # ImportError: No module named runtests
+  build-system = [ setuptools ];
+
+  # Uses unmaintained `unittest2` for testing
   doCheck = false;
 
   meta = {
@@ -23,4 +26,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ koral ];
     license = lib.licenses.bsd2WithViews;
   };
-}
+})
