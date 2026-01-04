From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/69] python3Packages.qtile-bonsai: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:34 +0000
Message-ID: <476981.patch.b163155ab9d5@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/b163155ab9d56b0112c0885e7d623a92739337dd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile-bonsai/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/qtile-bonsai/default.nix b/pkgs/development/python-modules/qtile-bonsai/default.nix
index f632fcceaae3..8c2310f0530e 100644
--- a/pkgs/development/python-modules/qtile-bonsai/default.nix
+++ b/pkgs/development/python-modules/qtile-bonsai/default.nix
@@ -12,7 +12,7 @@
   pytestCheckHook,
   qtile,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "qtile-bonsai";
   version = "0.6.0";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "aravinda0";
     repo = "qtile-bonsai";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-JCElI4Ymr99p9dj++N9lyTFNmikntBwwImYREXFsUo0=";
   };
 
@@ -60,7 +60,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "qtile_bonsai" ];
 
   meta = {
-    changelog = "https://github.com/aravinda0/qtile-bonsai/releases/tag/${version}";
+    changelog = "https://github.com/aravinda0/qtile-bonsai/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/aravinda0/qtile-bonsai";
     description = "Flexible layout for the qtile tiling window manager";
     license = lib.licenses.mit;
@@ -69,4 +69,4 @@ buildPythonPackage rec {
       sigmanificient
     ];
   };
-}
+})
