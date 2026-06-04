From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.anyqt: modernize
Date: Thu, 04 Jun 2026 12:31:28 +0000
Message-ID: <527956.patch.0cf9d2ef8e8d@nixpkgs.nixlore.dev>
In-Reply-To: <527956@nixpkgs.nixlore.dev>
References: <527956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527956/commits/0cf9d2ef8e8d4e9155a7d75e8a9e5ca05df70d82
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyqt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
index 3133829a8ba1..b7c6f5bc5967 100644
--- a/pkgs/development/python-modules/anyqt/default.nix
+++ b/pkgs/development/python-modules/anyqt/default.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "anyqt";
   version = "0.2.1";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ales-erjavec";
     repo = "anyqt";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-iDUgu+x9rnpxpHzO7Rf2rJFXsheivrK7HI3FUbomkTU=";
   };
 
@@ -49,4 +49,4 @@ buildPythonPackage rec {
     license = [ lib.licenses.gpl3Only ];
     maintainers = [ lib.maintainers.lucasew ];
   };
-}
+})
