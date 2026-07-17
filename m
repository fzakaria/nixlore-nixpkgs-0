From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.click-log: modernize
Date: Fri, 17 Jul 2026 09:42:14 +0000
Message-ID: <542889.patch.011ba9d548d4@nixpkgs.nixlore.dev>
In-Reply-To: <542889@nixpkgs.nixlore.dev>
References: <542889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542889/commits/011ba9d548d41c33dcde6cbba6ba9f906362a3b6
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click-log/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/click-log/default.nix b/pkgs/development/python-modules/click-log/default.nix
index fe1c776e9899..2a3daa4e370d 100644
--- a/pkgs/development/python-modules/click-log/default.nix
+++ b/pkgs/development/python-modules/click-log/default.nix
@@ -6,13 +6,16 @@
   click,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "click-log";
   version = "0.4.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    pname = "click-log";
+    inherit (finalAttrs) version;
     hash = "sha256-OXD4VwrFRJEje82z2KtePu9sBX3yn4w9EVGlGpwjuXU=";
   };
 
@@ -20,10 +23,12 @@ buildPythonPackage rec {
 
   dependencies = [ click ];
 
+  pythonImportsCheck = [ "click_log" ];
+
   meta = {
     homepage = "https://github.com/click-contrib/click-log/";
     description = "Logging integration for Click";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
