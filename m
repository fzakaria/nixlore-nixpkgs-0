From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oci-lexer-parser: 0.1.2-unstable-2026-08-03 -> 0.5.0
Date: Thu, 20 Aug 2026 00:21:19 +0000
Message-ID: <554531.patch.43481c1f9920@nixpkgs.nixlore.dev>
In-Reply-To: <554531@nixpkgs.nixlore.dev>
References: <554531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554531/commits/43481c1f9920d54f6ec68e637539f39504a313f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NetSPI/oci-lexer-parser/compare/0.1.2-unstable-2026-08-03...0.5.0

Changelog: https://github.com/NetSPI/oci-lexer-parser/releases/tag/0.5.0
---
 .../python-modules/oci-lexer-parser/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/oci-lexer-parser/default.nix b/pkgs/development/python-modules/oci-lexer-parser/default.nix
index b8784f926d83..083fb5909077 100644
--- a/pkgs/development/python-modules/oci-lexer-parser/default.nix
+++ b/pkgs/development/python-modules/oci-lexer-parser/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oci-lexer-parser";
-  version = "0.1.2-unstable-2026-08-03";
+  version = "0.5.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,9 +18,8 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "NetSPI";
     repo = "oci-lexer-parser";
-    # https://github.com/NetSPI/oci-lexer-parser/issues/15
-    rev = "bc3c90c411009cf12ad44690d4ad2a0b172f9f1b";
-    hash = "sha256-AAOPMR94zH57pW5S8NAjzakXR3CyI5kLFXwfvOoOn4c=";
+    tag = finalAttrs.version;
+    hash = "sha256-h1eZgw2k5QOsU6KyYIDuuWu+wRRcZc30u0mJ2g3TL1w=";
   };
 
   build-system = [ setuptools ];
@@ -36,6 +35,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Utility to convert OCI IAM Policy Statements and Dynamic Group Matching Rules to serialized JSON output";
     homepage = "https://github.com/NetSPI/oci-lexer-parser";
+    changelog = "https://github.com/NetSPI/oci-lexer-parser/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
