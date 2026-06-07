From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cccolutils: modernize
Date: Sun, 07 Jun 2026 02:20:53 +0000
Message-ID: <529001.patch.3de7dbbd4003@nixpkgs.nixlore.dev>
In-Reply-To: <529001@nixpkgs.nixlore.dev>
References: <529001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529001/commits/3de7dbbd400390931eb8c26a8db69e448a9b26b5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cccolutils/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cccolutils/default.nix b/pkgs/development/python-modules/cccolutils/default.nix
index 6ad65300fbfa..569016231253 100644
--- a/pkgs/development/python-modules/cccolutils/default.nix
+++ b/pkgs/development/python-modules/cccolutils/default.nix
@@ -10,14 +10,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cccolutils";
   version = "1.5";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "CCColUtils";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-YzKjG43biRbTZKtzSUHHhtzOfcZfzISHDFolqzrBjL8=";
   };
 
@@ -40,4 +42,4 @@ buildPythonPackage rec {
     homepage = "https://pagure.io/cccolutils";
     license = lib.licenses.gpl2Plus;
   };
-}
+})
