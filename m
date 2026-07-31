From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.text-unidecode: modernize
Date: Fri, 31 Jul 2026 14:18:28 +0000
Message-ID: <547773.patch.3a5bfda8e80e@nixpkgs.nixlore.dev>
In-Reply-To: <547773@nixpkgs.nixlore.dev>
References: <547773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547773/commits/3a5bfda8e80e6e30d11db7315bf3083bf2a4b1a2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/text-unidecode/default.nix          | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/text-unidecode/default.nix b/pkgs/development/python-modules/text-unidecode/default.nix
index ec1eb34618b6..d93281108ab2 100644
--- a/pkgs/development/python-modules/text-unidecode/default.nix
+++ b/pkgs/development/python-modules/text-unidecode/default.nix
@@ -6,13 +6,15 @@
   pytest,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "text-unidecode";
   version = "1.3";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-utZgO7FNJ5GTEHcUsoi+IGysVl36SapbEFKU3VxKq5M=";
   };
 
@@ -24,9 +26,11 @@ buildPythonPackage rec {
     py.test
   '';
 
+  pythonImportsCheck = [ "text_unidecode" ];
+
   meta = {
     description = "Most basic Text::Unidecode port";
     homepage = "https://github.com/kmike/text-unidecode";
     license = lib.licenses.artistic1;
   };
-}
+})
