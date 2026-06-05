From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.argparse-addons: modernize
Date: Fri, 05 Jun 2026 04:48:08 +0000
Message-ID: <528217.patch.7a76dc6eaff7@nixpkgs.nixlore.dev>
In-Reply-To: <528217@nixpkgs.nixlore.dev>
References: <528217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528217/commits/7a76dc6eaff77414af77ec0ae9520c1df69c1090
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/argparse-addons/default.nix            | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/argparse-addons/default.nix b/pkgs/development/python-modules/argparse-addons/default.nix
index 75154cee0b4b..07f17e83498f 100644
--- a/pkgs/development/python-modules/argparse-addons/default.nix
+++ b/pkgs/development/python-modules/argparse-addons/default.nix
@@ -5,14 +5,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "argparse-addons";
   version = "0.12.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "argparse_addons";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-YyKg3NcGiH52MI0jE21bhtoOq3WigtxklnAdEhC0YK8=";
   };
 
@@ -28,4 +30,4 @@ buildPythonPackage rec {
       frogamic
     ];
   };
-}
+})
