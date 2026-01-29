From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.mozart-api: migrate to finalAttrs
Date: Thu, 29 Jan 2026 21:51:01 +0000
Message-ID: <485150.patch.0e9e7de81eed@nixpkgs.nixlore.dev>
In-Reply-To: <485150@nixpkgs.nixlore.dev>
References: <485150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485150/commits/0e9e7de81eedaab584de143f4d200c4829f0b9a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mozart-api/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mozart-api/default.nix b/pkgs/development/python-modules/mozart-api/default.nix
index 0e5cdee4e574..105d1a22ac13 100644
--- a/pkgs/development/python-modules/mozart-api/default.nix
+++ b/pkgs/development/python-modules/mozart-api/default.nix
@@ -16,14 +16,14 @@
   zeroconf,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mozart-api";
   version = "5.3.1.108.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "mozart_api";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-ilUSGgc4m6iMBUuSI7qt7c4DAE8cOPTzLGeQ4JQAB8U=";
   };
 
@@ -50,8 +50,8 @@ buildPythonPackage rec {
   meta = {
     description = "REST API for the Bang & Olufsen Mozart platform";
     homepage = "https://github.com/bang-olufsen/mozart-open-api";
-    changelog = "https://github.com/bang-olufsen/mozart-open-api/releases/tag/${version}";
+    changelog = "https://github.com/bang-olufsen/mozart-open-api/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
