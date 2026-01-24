From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyairobotrest: migrate to finalAttrs
Date: Sat, 24 Jan 2026 10:09:10 +0000
Message-ID: <483313.patch.805ef46f3b75@nixpkgs.nixlore.dev>
In-Reply-To: <483313@nixpkgs.nixlore.dev>
References: <483313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483313/commits/805ef46f3b75a9d4723d87ff208547eedc59d4ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyairobotrest/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyairobotrest/default.nix b/pkgs/development/python-modules/pyairobotrest/default.nix
index 89802301ce90..750e0d3f98b6 100644
--- a/pkgs/development/python-modules/pyairobotrest/default.nix
+++ b/pkgs/development/python-modules/pyairobotrest/default.nix
@@ -8,7 +8,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyairobotrest";
   version = "0.3.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mettolen";
     repo = "pyairobotrest";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-PYrxQgWlcF7a/gwbJLL1JFrM+5HM3nQco9Yzy3qV1HM=";
   };
 
@@ -34,10 +34,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/mettolen/pyairobotrest/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/mettolen/pyairobotrest/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Python library for controlling Airobot TE1 thermostats via local REST API";
     homepage = "https://github.com/mettolen/pyairobotrest";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
