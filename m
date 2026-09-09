From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.configobj: modernize
Date: Wed, 09 Sep 2026 11:43:34 +0000
Message-ID: <561578.patch.2ef44f8aa4e0@nixpkgs.nixlore.dev>
In-Reply-To: <561578@nixpkgs.nixlore.dev>
References: <561578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561578/commits/2ef44f8aa4e0823ebbfcebc3c9d4e67c04b780f1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/configobj/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/configobj/default.nix b/pkgs/development/python-modules/configobj/default.nix
index 3044887680f2..e534598e202a 100644
--- a/pkgs/development/python-modules/configobj/default.nix
+++ b/pkgs/development/python-modules/configobj/default.nix
@@ -8,15 +8,17 @@
   six,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "configobj";
   version = "5.0.9";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "DiffSK";
     repo = "configobj";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-duPCGBaHCXp4A6ZHLnyL1SZtR7K4FJ4hs5wCE1V9WB4=";
   };
 
@@ -33,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "Config file reading, writing and validation";
     homepage = "https://github.com/DiffSK/configobj";
-    changelog = "https://github.com/DiffSK/configobj/blob/v${version}/CHANGES.rst";
+    changelog = "https://github.com/DiffSK/configobj/blob/v${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
