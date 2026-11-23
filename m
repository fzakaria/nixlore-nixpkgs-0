From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythpn3Packages.zodbpickle: migrate to finalAttrs
Date: Mon, 23 Nov 2026 01:55:02 +0000
Message-ID: <591936.patch.63c9b8fa4d9c@nixpkgs.nixlore.dev>
In-Reply-To: <591936@nixpkgs.nixlore.dev>
References: <591936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591936/commits/63c9b8fa4d9c49cf37a52f34d24d403380b78b4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zodbpickle/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zodbpickle/default.nix b/pkgs/development/python-modules/zodbpickle/default.nix
index b84c61df19d4..805a4cf64dca 100644
--- a/pkgs/development/python-modules/zodbpickle/default.nix
+++ b/pkgs/development/python-modules/zodbpickle/default.nix
@@ -6,13 +6,13 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "zodbpickle";
   version = "4.6";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-9mt+3Ck8P3He3Z+RgclszstYNWD1Ey3g+/0HJ7n26qE=";
   };
 
@@ -38,11 +38,11 @@ buildPythonPackage rec {
   meta = {
     description = "Fork of Python's pickle module to work with ZODB";
     homepage = "https://github.com/zopefoundation/zodbpickle";
-    changelog = "https://github.com/zopefoundation/zodbpickle/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/zopefoundation/zodbpickle/blob/${finalAttrs.version}/CHANGES.rst";
     license = with lib.licenses; [
       psfl
       zpl21
     ];
     maintainers = [ ];
   };
-}
+})
