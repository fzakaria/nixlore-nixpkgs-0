From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.boa-api: modernize
Date: Sat, 06 Jun 2026 15:06:27 +0000
Message-ID: <528829.patch.eeb5f408a6b5@nixpkgs.nixlore.dev>
In-Reply-To: <528829@nixpkgs.nixlore.dev>
References: <528829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528829/commits/eeb5f408a6b5585abdd26cc0045c7a0ddebf0e71
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boa-api/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/boa-api/default.nix b/pkgs/development/python-modules/boa-api/default.nix
index ff8aef178e1b..a47328534272 100644
--- a/pkgs/development/python-modules/boa-api/default.nix
+++ b/pkgs/development/python-modules/boa-api/default.nix
@@ -5,16 +5,18 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "boa-api";
   version = "0.1.14";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "boalang";
     repo = "api-python";
-    tag = "v${version}";
-    sha256 = "sha256-8tt68NLi5ewSKiHdu3gDawTBPylbDmB4zlUUqa7EQuY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8tt68NLi5ewSKiHdu3gDawTBPylbDmB4zlUUqa7EQuY=";
   };
 
   build-system = [ setuptools ];
@@ -27,8 +29,8 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/boalang/api-python";
     description = "Python client API for communicating with Boa's (https://boa.cs.iastate.edu/) XML-RPC based services";
-    changelog = "https://github.com/boalang/api-python/blob/${src.rev}/Changes.txt";
+    changelog = "https://github.com/boalang/api-python/blob/${finalAttrs.src.rev}/Changes.txt";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ swflint ];
   };
-}
+})
