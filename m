From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cock: modernize
Date: Mon, 08 Jun 2026 12:58:15 +0000
Message-ID: <529519.patch.517c548186f0@nixpkgs.nixlore.dev>
In-Reply-To: <529519@nixpkgs.nixlore.dev>
References: <529519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529519/commits/517c548186f088431cba35107df4a1ee2dfc871f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cock/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cock/default.nix b/pkgs/development/python-modules/cock/default.nix
index 4ead91e94aac..7344a660f155 100644
--- a/pkgs/development/python-modules/cock/default.nix
+++ b/pkgs/development/python-modules/cock/default.nix
@@ -8,13 +8,15 @@
   pyyaml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cock";
   version = "0.11.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-Hi8aFxATsYcEO6qNzZnF73V8WLTQjb6Dw2xF4VgT2o4=";
   };
 
@@ -26,9 +28,11 @@ buildPythonPackage rec {
     pyyaml
   ];
 
+  pythonImportsCheck = [ "cock" ];
+
   meta = {
     homepage = "https://github.com/pohmelie/cock";
     description = "Configuration file with click";
     license = lib.licenses.mit;
   };
-}
+})
