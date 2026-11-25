From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.a2wsgi: use finalAttrs
Date: Wed, 25 Nov 2026 13:52:03 +0000
Message-ID: <593075.patch.38e0b24ba4c9@nixpkgs.nixlore.dev>
In-Reply-To: <593075@nixpkgs.nixlore.dev>
References: <593075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593075/commits/38e0b24ba4c966e2998b2ff783cc57b503ea3e32
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/a2wsgi/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/a2wsgi/default.nix b/pkgs/development/python-modules/a2wsgi/default.nix
index e38f47e6bcd8..d911068a6229 100644
--- a/pkgs/development/python-modules/a2wsgi/default.nix
+++ b/pkgs/development/python-modules/a2wsgi/default.nix
@@ -10,13 +10,14 @@
   starlette,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "a2wsgi";
   version = "1.10.10";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "a2wsgi";
+    version = finalAttrs.version;
     hash = "sha256-pbz/tSCBujnfDV6aiE/G+BnZLjpCOJNDunfL+An+H0U=";
   };
 
@@ -41,4 +42,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
-}
+})
