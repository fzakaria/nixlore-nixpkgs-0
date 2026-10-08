From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gevent: enable structuredAttrs, use finalAttrs
Date: Thu, 08 Oct 2026 16:12:04 +0000
Message-ID: <571786.patch.11675607eb7c@nixpkgs.nixlore.dev>
In-Reply-To: <571786@nixpkgs.nixlore.dev>
References: <571786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571786/commits/11675607eb7c11e30a484304733ad62d1593fd22
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gevent/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index ed4e5257348f..2a5ee8b82425 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -22,13 +22,13 @@
   pika,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gevent";
   version = "26.5.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-FlXrBMHiDXGyqko8dSgWLdWP9sxGoDevHwH1NMgP77o=";
   };
 
@@ -75,6 +75,8 @@ buildPythonPackage rec {
   }
   // lib.filterAttrs (k: v: lib.hasInfix "gevent" k) python.pkgs;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Coroutine-based networking library";
     homepage = "http://www.gevent.org/";
@@ -82,4 +84,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ bjornfor ];
     platforms = lib.platforms.unix;
   };
-}
+})
