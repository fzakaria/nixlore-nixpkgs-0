From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.guessit: modernize
Date: Fri, 31 Jul 2026 14:17:01 +0000
Message-ID: <547771.patch.c90abd9bcba9@nixpkgs.nixlore.dev>
In-Reply-To: <547771@nixpkgs.nixlore.dev>
References: <547771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547771/commits/c90abd9bcba9131ea27ea726a34047ee42f50c06
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/guessit/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/guessit/default.nix b/pkgs/development/python-modules/guessit/default.nix
index 192ec1bd64b0..0d5f90b96c94 100644
--- a/pkgs/development/python-modules/guessit/default.nix
+++ b/pkgs/development/python-modules/guessit/default.nix
@@ -13,13 +13,16 @@
   pyyaml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "guessit";
   version = "3.8.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
+    pname = "guessit";
+    inherit (finalAttrs) version;
     hash = "sha256-Zhn8u/mgUQ7IwsM3RMQlHK0FB7HVc9Bch13hftxe2+0=";
   };
 
@@ -47,8 +50,8 @@ buildPythonPackage rec {
     description = "Python library that extracts as much information as possible from a video filename";
     mainProgram = "guessit";
     homepage = "https://guessit-io.github.io/guessit/";
-    changelog = "https://github.com/guessit-io/guessit/raw/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/guessit-io/guessit/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.lgpl3Only;
     maintainers = [ ];
   };
-}
+})
