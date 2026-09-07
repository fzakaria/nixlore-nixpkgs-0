From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dashing: modernize
Date: Mon, 07 Sep 2026 11:28:47 +0000
Message-ID: <560846.patch.11c48ccdf13e@nixpkgs.nixlore.dev>
In-Reply-To: <560846@nixpkgs.nixlore.dev>
References: <560846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560846/commits/11c48ccdf13e3189e013e6a1650027a8648be6a8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dashing/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dashing/default.nix b/pkgs/development/python-modules/dashing/default.nix
index 16c148768bd2..30c4bd106c12 100644
--- a/pkgs/development/python-modules/dashing/default.nix
+++ b/pkgs/development/python-modules/dashing/default.nix
@@ -6,13 +6,15 @@
   blessed,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dashing";
   version = "0.1.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-JRRgjg8pp3Xb0bERFWEhnOg9U8+kuqL+QQH6uE/Vbxs=";
   };
 
@@ -20,10 +22,12 @@ buildPythonPackage rec {
 
   dependencies = [ blessed ];
 
+  pythonImportsCheck = [ "dashing" ];
+
   meta = {
     homepage = "https://github.com/FedericoCeratto/dashing";
     description = "Terminal dashboards for Python";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ juliusrickert ];
   };
-}
+})
