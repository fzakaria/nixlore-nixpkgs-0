From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dissect-apfs: migrate to finalAttrs
Date: Mon, 02 Mar 2026 18:59:23 +0000
Message-ID: <495912.patch.73462abde494@nixpkgs.nixlore.dev>
In-Reply-To: <495912@nixpkgs.nixlore.dev>
References: <495912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495912/commits/73462abde4943e2818cb73aa2ad0d347bdd6cc49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-apfs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-apfs/default.nix b/pkgs/development/python-modules/dissect-apfs/default.nix
index ced0a981e743..de5130c654de 100644
--- a/pkgs/development/python-modules/dissect-apfs/default.nix
+++ b/pkgs/development/python-modules/dissect-apfs/default.nix
@@ -12,7 +12,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dissect-apfs";
   version = "1.1";
   pyproject = true;
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.apfs";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-DCLaDXLE3WkWUNOhZpROaTxMrSF+of30G8D2ZXivJEg=";
   };
 
@@ -49,8 +49,8 @@ buildPythonPackage rec {
   meta = {
     description = "Dissect module implementing a parser for APFS";
     homepage = "https://github.com/fox-it/dissect.apfs";
-    changelog = "https://github.com/fox-it/dissect.apfs/releases/tag/${src.tag}";
+    changelog = "https://github.com/fox-it/dissect.apfs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
